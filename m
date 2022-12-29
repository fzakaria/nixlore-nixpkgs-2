From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos: improve errors caused by infinite types
Date: Thu, 29 Dec 2022 12:44:57 +0000
Message-ID: <208227.patch.f15728151ff2@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227/commits/f15728151ff275a8f3ec27bed0e33a1c2baa31f8
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add more context to stack traces caused by infinite recursion when
evaluating an option's type.
---
 lib/modules.nix | 12 ++++++++++--
 lib/options.nix |  3 ++-
 2 files changed, 12 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index caabfee5710e..84cc342876a8 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -869,9 +869,17 @@ rec {
   # option declarations in submodules have accurate position information.
   # TODO: Merge this into mergeOptionDecls
   fixupOptionType = loc: opt:
-    if opt.type.getSubModules or null == null
+    builtins.addErrorContext ''
+      while evaluating the type of option `${showOption loc}`
+
+      ====================================
+      A possible cause for the error is that `${showOption loc}` has a recursively
+      defined type that does not use `types.recursive`.
+      ====================================
+    ''
+    (if opt.type.getSubModules or null == null
     then opt // { type = opt.type or types.unspecified; }
-    else opt // { type = opt.type.substSubModules opt.options; options = []; };
+    else opt // { type = opt.type.substSubModules opt.options; options = []; });
 
 
   /* Properties. */
diff --git a/lib/options.nix b/lib/options.nix
index 9425e803c056..9e27a90d2639 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -222,7 +222,7 @@ rec {
     concatMap (opt:
       let
         name = showOption opt.loc;
-        docOption = rec {
+        docOption = {
           loc = opt.loc;
           inherit name;
           description = opt.description or null;
@@ -256,6 +256,7 @@ rec {
       in
         # To find infinite recursion in NixOS option docs:
         # builtins.trace opt.loc
+        builtins.seq docOption.type # gives more useful traces
         [ docOption ] ++ optionals subOptionsVisible subOptions) (collect isOption options);
 
 
