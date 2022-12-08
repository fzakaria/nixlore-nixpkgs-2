From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cue: init writeCueValidator
Date: Thu, 08 Dec 2022 20:51:17 +0000
Message-ID: <205187.patch.eca3b89ac269@nixpkgs.nixlore.dev>
In-Reply-To: <205187@nixpkgs.nixlore.dev>
References: <205187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205187/commits/eca3b89ac269c0c08cb522d5d9fd5f5395b651a5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds `writeCueValidator`, which writes a Cue-validating shell script
(see https://cuelang.org/).
---
 pkgs/development/tools/cue/validator.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/tools/cue/validator.nix

diff --git a/pkgs/development/tools/cue/validator.nix b/pkgs/development/tools/cue/validator.nix
new file mode 100644
index 000000000000..3113628ae558
--- /dev/null
+++ b/pkgs/development/tools/cue/validator.nix
@@ -0,0 +1,12 @@
+{ cue, writeShellScript, lib }:
+cueSchemaFile: { document ? null }:
+  writeShellScript "validate-using-cue"
+  ''${cue}/bin/cue \
+      --all-errors \
+      --strict \
+      vet \
+      --concrete \
+      "$1" \
+      ${cueSchemaFile} \
+      ${lib.optionalString (document != null) "-d \"${document}\""}
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8825c82a6480..e0d0a5cf44b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2932,6 +2932,8 @@ with pkgs;
     buildGoModule = buildGo118Module; # tests fail with 1.19
   };
 
+  writeCueValidator = callPackage ../development/tools/cue/validator.nix { };
+
   cuelsp = callPackage ../development/tools/cuelsp {};
 
   cyclone-scheme = callPackage ../development/interpreters/cyclone { };
