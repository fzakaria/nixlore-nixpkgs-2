From: "puzzlewolf" <mail@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sequoia-octopus-librnp: init at 1.2.1
Date: Wed, 05 Jan 2022 11:42:23 +0000
Message-ID: <153590.patch.27969e5cba37@nixpkgs.nixlore.dev>
In-Reply-To: <153590@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590/commits/27969e5cba3734cf6d272ec6630361a8b3fe0a2e
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/security/sequoia/octopus-librnp.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/security/sequoia/octopus-librnp.nix

diff --git a/pkgs/tools/security/sequoia/octopus-librnp.nix b/pkgs/tools/security/sequoia/octopus-librnp.nix
new file mode 100644
index 000000000000..cff51f605828
--- /dev/null
+++ b/pkgs/tools/security/sequoia/octopus-librnp.nix
@@ -0,0 +1,43 @@
+{ stdenv
+, lib
+, rustPlatform
+, fetchFromGitLab
+, llvmPackages
+, pkg-config
+, openssl
+, sqlite
+, nettle
+, cargo
+, rustc
+, capnproto
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sequoia-octopus-librnp";
+  version = "1.2.1";
+
+  src = fetchFromGitLab {
+    owner = "sequoia-pgp";
+    repo = "sequoia-octopus-librnp";
+    rev = "v1.2.1";
+    hash = "sha256:1xmijvkgqqq35amjnnpccflqq2nz6w9jcnmyvp1c20wm8prrdkng";
+  };
+
+  cargoSha256 = "sha256:0d6935xgx7iih7k8mdb3mj6x1zcsghwz7klfrrrrqfr44hzs170d";
+
+  # Rust *-sys packages, like nettle-sys, require this to be set.
+  LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";
+
+  buildInputs = [ openssl sqlite nettle ];
+
+  nativeBuildInputs = [ pkg-config cargo rustc llvmPackages.clang capnproto ];
+
+  meta = with lib; {
+    description =
+      "A Sequoia-based OpenPGP Backend for Thunderbird";
+    homepage = "https://gitlab.com/sequoia-pgp/sequoia-octopus-librnp";
+    license = licenses.lgpl2Plus;
+    maintainers = with maintainers; [ puzzlewolf ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cba262f6b28a..dd74fedb2266 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9536,6 +9536,8 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
+  sequoia-octopus-librnp = callPackage ../tools/security/sequoia/octopus-librnp.nix { };
+
   sewer = callPackage ../tools/admin/sewer { };
 
   sfeed = callPackage ../tools/misc/sfeed { };
