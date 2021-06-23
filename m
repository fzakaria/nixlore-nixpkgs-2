From: "Ate Eskola" <ajieskola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dmd 2.096.1 -> dmd 2.097.0
Date: Wed, 23 Jun 2021 16:33:44 +0000
Message-ID: <127932.patch.970033f1662a@nixpkgs.nixlore.dev>
In-Reply-To: <127932@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932/commits/970033f1662a9ad5eb885ae6c9e51949e4ec731a
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dmd/default.nix | 24 ++++++++++++++--------
 pkgs/top-level/all-packages.nix            | 16 ++++++++++++---
 2 files changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
index 6e9442d31b6f..7b93d7a3b5ff 100644
--- a/pkgs/development/compilers/dmd/default.nix
+++ b/pkgs/development/compilers/dmd/default.nix
@@ -1,17 +1,23 @@
-{ callPackage, version }:
-if (version == "2.090.1") then callPackage ./bootstrap.nix { }
-else if (version == "2.095.1") then callPackage ./sourcebuild.nix {
-  inherit version;
+args @ { version, callPackage, ...}:
+if (version == "2.095.1") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
   dmdSha256 = "sha256:0faca1y42a1h16aml4lb7z118mh9k9fjx3xlw3ki5f1h3ln91xhk";
   druntimeSha256 = "sha256:0ad4pa5llr9m9wqbvfv4yrcra4zz9qxlh5kx43mrv48f9bcxm2ha";
   phobosSha256 = "sha256:04w6jw4izix2vbw62j13wvz6q3pi7vivxnmxqj0g8904j5g0cxjl";
-}
-else if (version == "2.096.1") then callPackage ./sourcebuild.nix {
-  inherit version;
+} // args)
+else if (version == "2.096.1") then callPackage ./sourcebuild.nix ({
   HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
   dmdSha256 = "sha256:04s5z2skhvjjxwpgdffgksk6whd2jsyrqb5f57icp1qvm1ywz1vb";
   druntimeSha256 = "sha256:1jzs6qrljs7nvq0dlld9l7f5n2yj306i5czpvxgxymbrcyzzh1q4";
   phobosSha256 = "sha256:0jyxkdy6h35z1cv22pqhx136mcpg8h2hwxr4j4lixpzyr8kw0i4d";
-}
-else abort "unsupported DMD version ${version}"
+} // args)
+else if (version == "2.097.0") then callPackage ./sourcebuild.nix ({
+  HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
+  dmdSha256 = "sha256:0rbbsxz91sp9kmn8qjkqjbx5p49l4xldjf55bay22nc6v6k5p3mk";
+  druntimeSha256 = "sha256:18jwqvls0dwjxr1zf76igybrr5kq0p1raskm26hrih9jh47vlpdx";
+  phobosSha256 = "sha256:1ipa3804zqnvywqw0g7rcy3vvd16sik2gvhjg1r8klnqviizvhgh";
+} // args)
+
+else callPackage ./sourcebuild.nix ({
+  HOST_DMD = "${callPackage ./bootstrap.nix { }}/bin/dmd";
+} // args) # caller needs to provide the hashes
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b12af4a0a6d9..71442240836a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4066,9 +4066,19 @@ in
 
   dleyna-server = callPackage ../development/libraries/dleyna-server { };
 
-  dmd_2_95 = callPackage ../development/compilers/dmd { version = "2.095.1"; };
-  dmd_2_96 = callPackage ../development/compilers/dmd { version = "2.096.1"; };
-  dmd = dmd_2_96;
+  dmd_2_95 = callPackage ../development/compilers/dmd
+  { version = "2.095.1";
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  };
+  dmd_2_96 = callPackage ../development/compilers/dmd
+  { version = "2.096.1";
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  };
+  dmd_2_97 = callPackage ../development/compilers/dmd
+  { version = "2.097.0";
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  };
+  dmd = dmd_2_97;
 
   dmg2img = callPackage ../tools/misc/dmg2img { };
 
