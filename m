From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] intermodal: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:26 +0000
Message-ID: <257958.patch.bd0d0f8e55ee@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/bd0d0f8e55ee57a1f5e609825f89bbfb37f2f2a2
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intermodal/package.nix | 36 ++++++++++++++++++++++++++
 pkgs/tools/misc/intermodal/default.nix | 36 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/in/intermodal/package.nix
 delete mode 100644 pkgs/tools/misc/intermodal/default.nix

diff --git a/pkgs/by-name/in/intermodal/package.nix b/pkgs/by-name/in/intermodal/package.nix
new file mode 100644
index 000000000000..e4a296333569
--- /dev/null
+++ b/pkgs/by-name/in/intermodal/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, rustPlatform, fetchFromGitHub, installShellFiles }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "intermodal";
+  version = "0.1.13";
+
+  src = fetchFromGitHub {
+    owner = "casey";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-hKMO7ZicXSYESXWKmDC2ILD996KoYDXS5HJExyXMdX4=";
+  };
+
+  cargoHash = "sha256-7vtUMG6mxAHKnbouyTsaUf1myJssxYoqAIOjc6m86Fo=";
+
+  # include_hidden test tries to use `chflags` on darwin
+  checkFlagsArray = lib.optionals stdenv.isDarwin [ "--skip=subcommand::torrent::create::tests::include_hidden" ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd imdl \
+      --bash <($out/bin/imdl completions bash) \
+      --fish <($out/bin/imdl completions fish) \
+      --zsh  <($out/bin/imdl completions zsh)
+  '';
+
+  meta = with lib; {
+    description = "User-friendly and featureful command-line BitTorrent metainfo utility";
+    homepage = "https://github.com/casey/intermodal";
+    changelog = "https://github.com/casey/intermodal/releases/tag/v${version}";
+    license = licenses.cc0;
+    maintainers = with maintainers; [ Br1ght0ne xrelkd ];
+    mainProgram = "imdl";
+  };
+}
diff --git a/pkgs/tools/misc/intermodal/default.nix b/pkgs/tools/misc/intermodal/default.nix
deleted file mode 100644
index e4a296333569..000000000000
--- a/pkgs/tools/misc/intermodal/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, installShellFiles }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "intermodal";
-  version = "0.1.13";
-
-  src = fetchFromGitHub {
-    owner = "casey";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-hKMO7ZicXSYESXWKmDC2ILD996KoYDXS5HJExyXMdX4=";
-  };
-
-  cargoHash = "sha256-7vtUMG6mxAHKnbouyTsaUf1myJssxYoqAIOjc6m86Fo=";
-
-  # include_hidden test tries to use `chflags` on darwin
-  checkFlagsArray = lib.optionals stdenv.isDarwin [ "--skip=subcommand::torrent::create::tests::include_hidden" ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd imdl \
-      --bash <($out/bin/imdl completions bash) \
-      --fish <($out/bin/imdl completions fish) \
-      --zsh  <($out/bin/imdl completions zsh)
-  '';
-
-  meta = with lib; {
-    description = "User-friendly and featureful command-line BitTorrent metainfo utility";
-    homepage = "https://github.com/casey/intermodal";
-    changelog = "https://github.com/casey/intermodal/releases/tag/v${version}";
-    license = licenses.cc0;
-    maintainers = with maintainers; [ Br1ght0ne xrelkd ];
-    mainProgram = "imdl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e0eddd85995..741886333d51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9400,8 +9400,6 @@ with pkgs;
 
   intel-media-sdk = callPackage ../development/libraries/intel-media-sdk { };
 
-  intermodal = callPackage ../tools/misc/intermodal { };
-
   internetarchive = with python3Packages; toPythonApplication internetarchive;
 
   invidious = callPackage ../servers/invidious {
