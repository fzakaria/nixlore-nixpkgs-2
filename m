From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uniffi-bindgen: remove
Date: Sat, 27 May 2023 21:48:05 +0000
Message-ID: <234510.patch.02914c3d0b95@nixpkgs.nixlore.dev>
In-Reply-To: <234510@nixpkgs.nixlore.dev>
References: <234510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234510/commits/02914c3d0b95c70e977e07d8231d98fc2aa5ed32
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/uniffi-bindgen/default.nix          | 43 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/development/tools/uniffi-bindgen/default.nix

diff --git a/pkgs/development/tools/uniffi-bindgen/default.nix b/pkgs/development/tools/uniffi-bindgen/default.nix
deleted file mode 100644
index 194cb4ac173b..000000000000
--- a/pkgs/development/tools/uniffi-bindgen/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib
-, rustPlatform
-, fetchCrate
-, makeWrapper
-, ktlint
-, yapf
-, rubocop
-, rustfmt
-, nix-update-script
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "uniffi-bindgen";
-  version = "0.22.0";
-
-  src = fetchCrate {
-    inherit pname version;
-    sha256 = "sha256-cUJsfAlzdoGMeFcdXwdPU0JcruneY60pssJPkJtb5gs=";
-  };
-
-  cargoSha256 = "sha256-k5uIR5rO4T1Xsu50vdLxCgSsVkNcxXHT4MitnMZkY6g=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  checkFlags = [
-    # this test assumes it is run from the repository
-    "--skip=test::test_guessing_of_crate_root_directory_from_udl_file"
-  ];
-
-  postFixup = ''
-    wrapProgram "$out/bin/uniffi-bindgen" \
-      --suffix PATH : ${lib.strings.makeBinPath [ ktlint yapf rubocop rustfmt ] }
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Toolkit for building cross-platform software components in Rust";
-    homepage = "https://mozilla.github.io/uniffi-rs/";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ figsoda vtuan10 ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6905dc50940a..67538ab89e2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1690,6 +1690,7 @@ mapAliases ({
   ufraw = throw "ufraw is unmaintained and has been removed from nixpkgs. Its successor, nufraw, doesn't seem to be stable enough. Consider using Darktable for now"; # Added 2020-01-11
   ultrastardx-beta = throw "'ultrastardx-beta' has been renamed to/replaced by 'ultrastardx'"; # Converted to throw 2022-02-22
   unicorn-emu = unicorn; # Added 2020-10-29
+  uniffi-bindgen = throw "uniffi-bindgen has been removed since upstream no longer provides a standalone package for the CLI";
   unifi-poller = unpoller; # Added 2022-11-24
   unifiStable = unifi6; # Added 2020-12-28
   unity3d = throw "'unity3d' is unmaintained, has seen no updates in years and depends on deprecated GTK2"; # Added 2022-06-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a83fb9b495c..af3e56f98327 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6339,8 +6339,6 @@ with pkgs;
 
   unifdef = callPackage ../development/tools/misc/unifdef { };
 
-  uniffi-bindgen = callPackage ../development/tools/uniffi-bindgen { };
-
   unify = with python3Packages; toPythonApplication unify;
 
   unionfs-fuse = callPackage ../tools/filesystems/unionfs-fuse { };
