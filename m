From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib/types: make `either` expose submodules
Date: Thu, 29 Dec 2022 12:45:00 +0000
Message-ID: <208227.patch.e44066260435@nixpkgs.nixlore.dev>
In-Reply-To: <208227@nixpkgs.nixlore.dev>
References: <208227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208227/commits/e44066260435319fafb377bfdf6c535ee4f0e787
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change, the options in a submodule that is part of an `either`
type are now exposed in the manual.

This implementation should be satisfactory for most use cases, but it
has a bug: if both sides of the `either` are submodules, `getSubModules`
only returns the first type's submodules. Without this, I get "option
already defined" errors coming from `services.tor.settings.DNSPort`,
which has a type of the form `either someSubmodule (listOf someSubmodule)`.
This causes the submodules to be duplicated and I'm not sure how to fix
that right now.
---
 lib/types.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 8ba944d03ef6..b56c6b77ed37 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -838,6 +838,17 @@ rec {
           else if all (x: t2.check x) defList
                then t2.merge loc defs
           else mergeOneOption loc defs;
+      getSubOptions = prefix: t2.getSubOptions prefix // t1.getSubOptions prefix;
+      getSubModules =
+        if t1.getSubModules == null && t2.getSubModules == null then null
+        else if t1.getSubModules == null then t2.getSubModules
+        # FIXME If both t1 and t2 have submodules, we should return the concatenation of both lists;
+        # however this causes "option is already defined" errors seemingly due to `fixupOptionType`
+        # for types of the form `either someSubmodule (listOf someSubmodule)`.
+        else t1.getSubModules;
+      substSubModules = let
+        maybeSubstModules = t: m: let t' = t.substSubModules m; in if t' == null then t else t';
+      in m: either (maybeSubstModules t1 m) (maybeSubstModules t2 m);
       typeMerge = f':
         let mt1 = t1.typeMerge (elemAt f'.wrapped 0).functor;
             mt2 = t2.typeMerge (elemAt f'.wrapped 1).functor;
