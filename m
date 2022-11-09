From: =?utf-8?q?David_S=C3=A1nchez?= <david.sanchez.lt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cotp: init at v1.1.0
Date: Wed, 09 Nov 2022 20:14:35 +0000
Message-ID: <200427.patch.cbdb74136831@nixpkgs.nixlore.dev>
In-Reply-To: <200427@nixpkgs.nixlore.dev>
References: <200427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200427/commits/cbdb741368317e7ea527e657c92c9b144c8482ed
X-GitHub-Login: DavSanchez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         |  6 +++++
 pkgs/applications/misc/cotp/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 +++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/misc/cotp/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 99907a6877f8..1909d7ba0945 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3206,6 +3206,12 @@
     githubId = 798427;
     name = "Davor Babic";
   };
+  davsanchez = {
+    email = "davidslt+nixpkgs@pm.me";
+    github = "davsanchez";
+    githubId = 11422515;
+    name = "David Sánchez";
+  };
   dawidsowa = {
     email = "dawid_sowa@posteo.net";
     github = "dawidsowa";
diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
new file mode 100644
index 000000000000..70c671a44a36
--- /dev/null
+++ b/pkgs/applications/misc/cotp/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  AppKit,
+  libxcb,
+}:
+rustPlatform.buildRustPackage rec {
+  name = "cotp";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "replydev";
+    repo = "cotp";
+    rev = "v${version}";
+    sha256 = "sha256-SbS+ch7/45kZb49jW2mnRWQruLrfrNfeZFqEPHQKGUg=";
+  };
+
+  cargoSha256 = "sha256-2lIR3K4/hr4XSmNGFd/dhwoFOtEB9KSnUrZkcaCyc9k=";
+
+  buildInputs =
+    lib.optionals stdenv.isLinux [libxcb]
+    ++ lib.optionals stdenv.isDarwin [AppKit];
+
+  meta = with lib; {
+    homepage = "https://github.com/replydev/cotp";
+    description = "Trustworthy, encrypted, command-line TOTP/HOTP authenticator app with import functionality";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [davsanchez];
+    platforms = ["x86_64-linux" "aarch64-darwin"];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7a4fa6f3629..ead0329949d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -388,6 +388,10 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
+  cotp = callPackage ../applications/misc/cotp {
+    inherit (darwin.apple_sdk.frameworks) AppKit;
+  };
+
   cmark = callPackage ../development/libraries/cmark { };
 
   cmark-gfm = callPackage ../development/libraries/cmark-gfm { };
