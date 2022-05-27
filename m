From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos: add types.secretFile
Date: Fri, 27 May 2022 17:31:34 +0000
Message-ID: <174978.patch.fa226aa3bbc1@nixpkgs.nixlore.dev>
In-Reply-To: <174978@nixpkgs.nixlore.dev>
References: <174978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174978/commits/fa226aa3bbc17f99d9d4c48709d72970eda1ab5a
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like types.path but rejects bare paths which would have been copied to
the store. (and actually everything that is in the store).
---
 lib/types.nix                                 | 25 +++++++++++++++++++
 .../development/option-types.section.md       | 17 +++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/lib/types.nix b/lib/types.nix
index 2590d3e8710b..598fc629b783 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -56,6 +56,7 @@ let
     concatStringsSep
     escapeNixString
     isCoercibleToString
+    hasPrefix
     ;
   inherit (lib.trivial)
     boolToString
@@ -395,6 +396,30 @@ rec {
       merge = mergeEqualOption;
     };
 
+    secretFile = let
+      type = mkOptionType {
+        name = "secretFile";
+        description = "quoted path to a secret file";
+        # either the return value of makeWorldReadable or a proper string. We
+        # deliberately refuse paths, because toString x and "${x}" behave
+        # differently. Some modules might handle paths correctly, others will
+        # not, and anyway users can either quote the path or use makeWorldReadable.
+        check = x: ((isCoercibleToString x && (x.canBePublic or false)) || (isString x && !(hasPrefix "/nix/store" x))) && (hasPrefix "/" "${x}");
+        merge = mergeEqualOption;
+      };
+      makeWorldReadable = path:
+        # to make "${returnValue}" work, but still being able to store an attribute in it
+        if lib.isAttrs path then
+          path // { canBePublic = true; }
+        else
+          let res = {
+            toString = _: "${path}";
+            canBePublic = true;
+          };
+        in res;
+    in
+      type // { inherit makeWorldReadable; };
+
     listOf = elemType: mkOptionType rec {
       name = "listOf";
       description = "list of ${elemType.description}";
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 00f1d85bdb61..a0bdfb23054f 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -20,6 +20,23 @@ merging is handled.
     coerced to a string. Even if derivations can be considered as
     paths, the more specific `types.package` should be preferred.
 
+`types.secretFile`
+
+:   A string representing a filesystem path (starting with "/") to a file which
+    is supposed to remain secret.
+    Depending on how the module is implemented, setting an option of type
+    `types.path` to the literal value `/etc/secret_file` can make nix copy the
+    secret file at `nixos-rebuild` time to the store and thus make it world
+    readable. To avoid this behavior, it is enough to quote the path:
+    `"/etc/secret_file"`. This solution is simple, but it is easy to forget
+    about it. `types.secretFile` is design to prevent such mistakes.
+    Compared to `types.path`, this type adds further restrictions:
+    - only strings (as opposed to unquoted paths) are accepted as input.
+    - the string must not start by `/nix/store/`.
+    To bypass these restrictions you can pass the value to the function
+    `types.secretFile.makeWorldReadable`. This can be useful when writing NixOS
+    tests, as in this case the secret file is only an example value.
+
 `types.package`
 
 :   A top-level store path. This can be an attribute set pointing
