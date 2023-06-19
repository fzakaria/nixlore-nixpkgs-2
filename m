From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] I have added zenroom
Date: Mon, 19 Jun 2023 13:05:03 +0000
Message-ID: <238578.patch.a031e7e90319@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/a031e7e903193aae55116fd2b0321dac35f9c47e
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 CMake                                         |  0
 Ignoring                                      |  0
 Specify                                       |  0
 cmake                                         |  0
 fixing                                        |  0
 .../interpreters/zenroom/default.nix          | 39 ++++++++++++++++++
 .../interpreters/zenroom/default.nix.bak      | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 8 files changed, 82 insertions(+)
 create mode 100644 CMake
 create mode 100644 Ignoring
 create mode 100644 Specify
 create mode 100644 cmake
 create mode 100644 fixing
 create mode 100644 pkgs/development/interpreters/zenroom/default.nix
 create mode 100644 pkgs/development/interpreters/zenroom/default.nix.bak

diff --git a/CMake b/CMake
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/Ignoring b/Ignoring
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/Specify b/Specify
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/cmake b/cmake
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/fixing b/fixing
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
new file mode 100644
index 000000000000..1a8ab59ed2c7
--- /dev/null
+++ b/pkgs/development/interpreters/zenroom/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zenroom";
+  version = "3.5.0";
+
+  src = fetchurl {
+    url = "https://files.dyne.org/zenroom/nightly/zenroom-linux-amd64";
+    hash = "sha256-9xhQPrez4pk1zCzCyBqmNF/mkfChcA38p/s8//AwpZ8=";
+  };
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    install -m 550 $src $out/bin/zenroom
+  '';
+
+  
+
+  meta = with lib; {
+    homepage = "https://zenroom.org/";
+    description = "Crypto smart-contract executor.";
+    longDescription = ''
+      Zenroom is a tiny secure execution environment that integrates in any
+      platform and application, even on a chip or a web page.
+      It can authenticate, authorize access and execute human-readable
+      smart contracts for blockchains, databases and much more.
+      It helps to develop cryptography keeping it simple, understandable and
+      maintainable.
+    '';
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [jacksmithinsulander];
+    mainProgram = finalAttrs.pname;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/development/interpreters/zenroom/default.nix.bak b/pkgs/development/interpreters/zenroom/default.nix.bak
new file mode 100644
index 000000000000..2a86b19c6b45
--- /dev/null
+++ b/pkgs/development/interpreters/zenroom/default.nix.bak
@@ -0,0 +1,41 @@
+{ 
+  lib, 
+  stdenv, 
+  fetchFromGitHub, 
+  cmake, 
+  zsh,
+  vim,
+  makeWrapper
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zenroom";
+  version = "3.5.0";
+
+  src = fetchFromGitHub {
+    owner = "dyne";
+    repo = "Zenroom";
+    rev = "af36d717a611445eb88a2234be267802afe7cd88";
+    sha256 = "m+E65xPERBkBtPjNyzEx1J4WSwysa9LVRd4bnhYvT8c=";
+  };
+
+  nativeBuildInputs = [ cmake makeWrapper ];
+  buildInputs = [ zsh vim ];
+
+  meta = with lib; {
+    homepage = "https://zenroom.org/";
+    description = "Crypto smart-contract executor.";
+    longDescription = ''
+       Zenroom is a tiny secure execution environment that integrates in any 
+       platform and application, even on a chip or a web page. 
+       It can authenticate, authorize access and execute human-readable 
+       smart contracts for blockchains, databases and much more. 
+       It helps to develop cryptography keeping it simple, understandable and 
+       maintainable.	
+    '';
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [ jacksmithinsulander ];
+    mainProgram = finalAttrs.pname;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bbdb9270d92..bc75a0dbd3be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2505,6 +2505,8 @@ with pkgs;
 
   zesarux = callPackage ../applications/emulators/zesarux { };
 
+  zenroom = callPackage ../development/interpreters/zenroom { }; 
+
   zsnes = pkgsi686Linux.callPackage ../applications/emulators/zsnes { };
   zsnes2 = pkgsi686Linux.callPackage ../applications/emulators/zsnes/2.x.nix { };
 
