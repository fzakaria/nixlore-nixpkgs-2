From: "kalium" <kalium@kalium.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] micropro: init at 0.4
Date: Sat, 06 Jun 2020 18:33:43 +0000
Message-ID: <89689.patch.e46c68fd0e31@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689/commits/e46c68fd0e3168a655adba4eb06650df7fbb7c96
X-GitHub-Login: kaliumxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minipro is a utility for using the minipro TL866 series of universal programmers

corrected with suggestions from @IvarWithoutBones
---
 pkgs/development/tools/minipro/default.nix  | 44 +++++++++++++++++++++
 pkgs/development/tools/minipro/unstable.nix | 44 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 ++
 3 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/tools/minipro/default.nix
 create mode 100644 pkgs/development/tools/minipro/unstable.nix

diff --git a/pkgs/development/tools/minipro/default.nix b/pkgs/development/tools/minipro/default.nix
new file mode 100644
index 000000000000..48bfba23a742
--- /dev/null
+++ b/pkgs/development/tools/minipro/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, installShellFiles, fetchFromGitLab, pkg-config, libusb1 }:
+stdenv.mkDerivation rec {
+  pname = "minipro";
+  version = "0.4";
+
+  src = fetchFromGitLab {
+    owner = "DavidGriffith";
+    repo = "minipro";
+    rev = version;
+    sha256 = "17k2vanz0xrmvl5sa12jr1n4x5m2s7292qs79mvj40bxbhrcmaci";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libusb1
+  ];
+
+  preConfigure = ''
+    export PKG_CONFIG="${pkg-config}/bin/pkg-config";
+    substituteInPlace Makefile --replace '$(shell date "+%Y-%m-%d %H:%M:%S %z")' "1970-01-01 00:00:00 +0000"
+  '';
+
+  makeFlags = [ "-e minipro" ];
+
+  installPhase = ''
+    mkdir $out/bin $out/lib/udev/rules.d -pv
+    cp -rv ./minipro $out/bin/
+    mv udev/* $out/lib/udev/rules.d/ -v
+    installManPage ./man/minipro.1
+    installShellCompletion --bash ./bash_completion.d/minipro
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An open source program for controlling the MiniPRO TL866xx series of chip programmers";
+    homepage = "https://gitlab.com/DavidGriffith/minipro";
+    maintainers = with maintainers; [ kalium ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/minipro/unstable.nix b/pkgs/development/tools/minipro/unstable.nix
new file mode 100644
index 000000000000..b9e53d8827e8
--- /dev/null
+++ b/pkgs/development/tools/minipro/unstable.nix
@@ -0,0 +1,44 @@
+{ stdenv, installShellFiles, fetchFromGitLab, pkg-config, libusb1 }:
+stdenv.mkDerivation rec {
+  pname = "minipro";
+  version = "unstable-2020-04-18";
+
+  src = fetchFromGitLab {
+    owner = "DavidGriffith";
+    repo = "minipro";
+    rev = version;
+    sha256 = "0jv2nw2rx5di71fmzavhjw31iz5v1v7azkdlmqjwk4lzincrkxxv";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libusb1
+  ];
+
+  preConfigure = ''
+    export PKG_CONFIG="${pkg-config}/bin/pkg-config";
+    substituteInPlace Makefile --replace '$(shell date "+%Y-%m-%d %H:%M:%S %z")' "1970-01-01 00:00:00 +0000"
+  '';
+
+  makeFlags = [ "-e minipro" ];
+
+  installPhase = ''
+    mkdir $out/bin $out/lib/udev/rules.d -pv
+    cp -rv ./minipro $out/bin/
+    mv udev/* $out/lib/udev/rules.d/ -v
+    installManPage ./man/minipro.1
+    installShellCompletion --bash ./bash_completion.d/minipro
+  '';
+
+  meta = with stdenv.lib; {
+    description = "An open source program for controlling the MiniPRO TL866xx series of chip programmers";
+    homepage = "https://gitlab.com/DavidGriffith/minipro";
+    maintainers = with maintainers; [ kalium ];
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bd298ce24ea2..45b49a5a615a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26679,6 +26679,9 @@ in
 
   omnisharp-roslyn = callPackage ../development/tools/omnisharp-roslyn { };
 
+  minipro = callPackage ../development/tools/minipro { };
+  minipro-unstable = callPackage ../development/tools/minipro/unstable.nix { };
+
   wasmtime = callPackage ../development/interpreters/wasmtime {};
 
   wfuzz = with python3Packages; toPythonApplication wfuzz;
