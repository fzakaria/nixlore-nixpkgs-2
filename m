From: "Pacman99" <pachum99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/modules: don't change disabled store paths Allows for modules in flakes to be disabled
Date: Sun, 28 Mar 2021 16:46:22 +0000
Message-ID: <117894.patch.f9d829bdb3c2@nixpkgs.nixlore.dev>
In-Reply-To: <117894@nixpkgs.nixlore.dev>
References: <117894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117894/commits/f9d829bdb3c27e069bbf9c019ab215a72daf942d
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index d3f10944e708..5d03a2ff1d44 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -23,6 +23,7 @@ let
     isAttrs
     isBool
     isFunction
+    isStorePath
     isString
     length
     mapAttrs
@@ -238,7 +239,7 @@ rec {
       # modules recursively. It returns the final list of unique-by-key modules
       filterModules = modulesPath: { disabled, modules }:
         let
-          moduleKey = m: if isString m then toString modulesPath + "/" + m else toString m;
+          moduleKey = m: if isString m && !isStorePath m then toString modulesPath + "/" + m else toString m;
           disabledKeys = map moduleKey disabled;
           keyFilter = filter (attrs: ! elem attrs.key disabledKeys);
         in map (attrs: attrs.module) (builtins.genericClosure {
