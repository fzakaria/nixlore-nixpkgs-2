From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lib.types.deferredModule: Allow path-typed module references
Date: Thu, 10 Mar 2022 21:49:23 +0000
Message-ID: <163617.patch.781c2e0789f7@nixpkgs.nixlore.dev>
In-Reply-To: <163617@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617/commits/781c2e0789f7f6b75454a8e986c675ad36e6ee36
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/deferred-module.nix            | 4 +---
 lib/tests/modules/define-settingsDict-a-is-b.nix | 3 +++
 lib/types.nix                                    | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)
 create mode 100644 lib/tests/modules/define-settingsDict-a-is-b.nix

diff --git a/lib/tests/modules/deferred-module.nix b/lib/tests/modules/deferred-module.nix
index dc8072d4e6c3..e963c5a845c1 100644
--- a/lib/tests/modules/deferred-module.nix
+++ b/lib/tests/modules/deferred-module.nix
@@ -34,9 +34,7 @@ in
 
     {
       _file = "default-a-is-b.nix";
-      default = { config, ... }: {
-        settingsDict.a = config.settingsDict.b;
-      };
+      default = ./define-settingsDict-a-is-b.nix;
     }
 
     {
diff --git a/lib/tests/modules/define-settingsDict-a-is-b.nix b/lib/tests/modules/define-settingsDict-a-is-b.nix
new file mode 100644
index 000000000000..42363f45f78d
--- /dev/null
+++ b/lib/tests/modules/define-settingsDict-a-is-b.nix
@@ -0,0 +1,3 @@
+{ config, ... }: {
+  settingsDict.a = config.settingsDict.b;
+}
diff --git a/lib/types.nix b/lib/types.nix
index 83882179d06d..f5d13ea10d28 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -543,7 +543,7 @@ rec {
     deferredModule = mkOptionType {
       name = "deferredModule";
       description = "module";
-      check = t: isAttrs t || isFunction t;
+      check = x: isAttrs x || isFunction x || path.check x;
       merge = loc: defs: map (def: lib.setDefaultModuleLocation "${def.file}, via option ${showOption loc}" def.value) defs;
     };
 
