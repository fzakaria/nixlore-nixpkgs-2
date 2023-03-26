From: "Seppe Soete" <info@seppesoete.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jja: init at 0.3.2
Date: Sun, 26 Mar 2023 15:26:16 +0000
Message-ID: <223263.patch.730ccdebfa38@nixpkgs.nixlore.dev>
In-Reply-To: <223263@nixpkgs.nixlore.dev>
References: <223263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223263/commits/730ccdebfa38ab6a14ba93a9c9be6fa09fa7a7f1
X-GitHub-Login: SeppeSoete
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  6 ++++++
 pkgs/tools/games/jja/default.nix | 33 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/games/jja/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4eefe3bea0f5..1ec3408f0575 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13675,6 +13675,12 @@
     githubId = 4805746;
     name = "Sebastian Jordan";
   };
+  seppesoete = {
+    email = "info@seppesoete.be";
+    github = "SeppeSoete";
+    githubId = 27622994;
+    name = "Seppe Soete";
+  };
   seqizz = {
     email = "seqizz@gmail.com";
     github = "seqizz";
diff --git a/pkgs/tools/games/jja/default.nix b/pkgs/tools/games/jja/default.nix
new file mode 100644
index 000000000000..2109ea7973c4
--- /dev/null
+++ b/pkgs/tools/games/jja/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, rustPlatform
+, pkg-config
+, openssl
+, fetchCrate
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "jja";
+  version = "0.3.2";
+
+  src = fetchCrate {
+    inherit pname version;
+    sha256 = "sha256-+MIEdEyQKnIzkBeIhKPNkSIICflEfE7vG1afcrU6Mws=";
+  };
+  cargoSha256 = "sha256-aaimBJIJI+bWMQcUPwFvCVNp6DyRc6OV3O9yTu7+K1g=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  meta = with lib; {
+    description = "A command line utility to interact with various chess file formats";
+    homepage = "https://git.sr.ht/~alip/jja";
+    platforms = platforms.all;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ seppesoete ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5fdd37c08d9d..2646e6f66ccf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39665,4 +39665,6 @@ with pkgs;
   duden = callPackage ../applications/misc/duden { };
 
   zf = callPackage ../tools/misc/zf { };
+
+  jja = callPackage ../tools/games/jja { };
 }
