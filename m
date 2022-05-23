From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box86: init at 0.2.6
Date: Mon, 23 May 2022 13:16:31 +0000
Message-ID: <174113.patch.45f7e1cb53c0@nixpkgs.nixlore.dev>
In-Reply-To: <174113@nixpkgs.nixlore.dev>
References: <174113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174113/commits/45f7e1cb53c0b5026a3db49c85ecc6a10f57c4ad
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: davidak <git@davidak.de>
---
 pkgs/applications/emulators/box86/default.nix | 68 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/applications/emulators/box86/default.nix

diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
new file mode 100644
index 000000000000..3d902dab32ba
--- /dev/null
+++ b/pkgs/applications/emulators/box86/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "box86";
+  version = "0.2.6";
+
+  src = fetchFromGitHub {
+    owner = "ptitSeb";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-rLh29Li3vyvaVaqg4USUNJ/Xm8YWpEZCLVMENxlOx9c=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DNOGIT=1"
+  ] ++ (
+    if stdenv.hostPlatform.system == "armv7l-linux" then
+      [
+        "-DARM_DYNAREC=ON"
+      ]
+    else
+      [
+        "-DCMAKE_C_FLAGS=\"-m32\""
+        "-DLD80BITS=1"
+        "-DNOALIGN=1"
+      ]
+  );
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm 0755 box86 "$out/bin/box86"
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    ctest
+    runHook postCheck
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/box86 -v
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    homepage = "https://box86.org/";
+    description = "Lets you run 32-bit Linux programs on arch 32-bit Linux systems";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gador ];
+    platforms = [ "armv7l-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97a767e06fab..f48f2b3ef88c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1257,6 +1257,8 @@ with pkgs;
 
   box64 = callPackage ../applications/emulators/box64 { };
 
+  box86 = callPackage ../applications/emulators/box86 { };
+
   caprice32 = callPackage ../applications/emulators/caprice32 { };
 
   ccemux = callPackage ../applications/emulators/ccemux { };
