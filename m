From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailwindcss-bin: init at 3.2.4
Date: Mon, 06 Feb 2023 03:40:03 +0000
Message-ID: <214869.patch.540252d00ee1@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869/commits/540252d00ee1631e5619dcff129ce72bb1e9cde5
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/tailwindcss/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/tools/tailwindcss/default.nix

diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
new file mode 100644
index 000000000000..c43239444649
--- /dev/null
+++ b/pkgs/development/tools/tailwindcss/default.nix
@@ -0,0 +1,59 @@
+{ lib, fetchurl, system, stdenv, runCommand, tailwindcss-bin }:
+
+let
+  pname = "tailwindcss";
+  version = "3.2.4";
+
+  archs = {
+    x86_64-linux = {
+      archStr = "linux-x64";
+      sha256 = "15hj95qdx7z3gdmhb3826h98296rk18j2yi0y0w55l8brdbyflnd";
+    };
+    aarch64-linux = {
+      archStr = "linux-arm64";
+      sha256 = "14icqfc5s3dalxa0pp481aj4i1nvcv0rnxhpv92k7mlfldrf80vk";
+    };
+    aarch64-darwin = {
+      archStr = "macos-arm64";
+      sha256 = "1p6gqpj718dfkgz6l6carrca65zlfyj8dayjnbdbh59mblqs6q86";
+    };
+    x86_64-darwin = {
+      archStr = "macos-x64";
+      sha256 = "02xc6q6pjkqc5vq6wby1sv3bnjjkjycg64khidccwx595dl95gzy";
+    };
+  };
+  srcFor = urlpart: fetchurl {
+    url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${version}/tailwindcss-${urlpart.archStr}";
+    inherit (urlpart) sha256;
+  };
+
+  src = srcFor archs.${system} or (throw "tailwind has not been packaged for ${system} yet.");
+in
+
+stdenv.mkDerivation {
+  inherit pname version src;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${src} $out/bin/tailwindcss
+    chmod 755 $out/bin/tailwindcss
+  '';
+
+  passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
+    ${tailwindcss-bin}/bin/tailwindcss --help > $out
+  '';
+
+  meta = with lib; {
+    description = "Command-line tool for the CSS framework with composable CSS classes";
+    homepage = "https://tailwindcss.com/blog/standalone-cli";
+    license = licenses.mit;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ tfc ];
+    platforms = builtins.attrNames archs;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c7abb7840b4c..83f5aba38d01 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1553,6 +1553,8 @@ with pkgs;
 
   systeroid = callPackage ../tools/system/systeroid { };
 
+  tailwindcss-bin = callPackage ../development/tools/tailwindcss { };
+
   tauon = callPackage ../applications/audio/tauon { };
 
   tere = callPackage ../tools/misc/tere { };
