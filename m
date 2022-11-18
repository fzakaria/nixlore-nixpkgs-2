From: "Candy Cloud" <candyc1oud@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-premium: init at 2022.08.26
Date: Fri, 18 Nov 2022 12:29:35 +0000
Message-ID: <201761.patch.c77f24a59459@nixpkgs.nixlore.dev>
In-Reply-To: <201761@nixpkgs.nixlore.dev>
References: <201761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201761/commits/c77f24a59459254e755c144735db77180c574418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/clash-premium/default.nix      | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/networking/clash-premium/default.nix

diff --git a/pkgs/tools/networking/clash-premium/default.nix b/pkgs/tools/networking/clash-premium/default.nix
new file mode 100644
index 000000000000..3fd10904f844
--- /dev/null
+++ b/pkgs/tools/networking/clash-premium/default.nix
@@ -0,0 +1,53 @@
+{ lib, stdenv, fetchurl, gzip }:
+
+let
+  inherit (stdenv.hostPlatform) system;
+
+  throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
+
+  sha256 = {
+    "x86_64-linux" = "sha256-F3Gn2b5zhgd+galkJIt5Hw2fDs9SGKPE7vxi+GRR3h0=";
+    "i686-linux" = "sha256-+wRLqFJIVf6lAkfK7war3xXdIFxbGLP5BnbE9yylrzM=";
+    "aarch64-linux" = "sha256-w4ZRrHFejXGUgQQ/N46AqVe/8+Bo5y1zRkA9p1OMQF0=";
+    "x86_64-darwin" = "sha256-2zQ1oeqo5w6lZYVkOcKph9Z9spfvgiImOUjlGYR3p6s=";
+    "aarch64-darwin" = "sha256-Jc7vxdsN29gSzNtdlD6R1LnQh/5MF4fYkIL7PS4La0o=";
+  }."${system}" or throwSystem;
+
+  platform = {
+    "x86_64-linux" = "linux-amd64";
+    "i686-linux" = "linux-386";
+    "aarch64-linux" = "linux-armv8";
+    "x86_64-darwin" = "darwin-amd64";
+    "aarch64-darwin" = "darwin-arm64";
+  }."${system}" or throwSystem;
+
+in
+stdenv.mkDerivation rec {
+  pname = "clash-premium";
+  version = "2022.08.26";
+
+  src = fetchurl {
+    url = "https://github.com/Dreamacro/clash/releases/download/premium/clash-${platform}-${version}.gz";
+    inherit sha256;
+  };
+
+  unpackPhase = ''
+    ${gzip}/bin/gzip -dc $src > clash
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 clash $out/bin/clash
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Close-sourced pre-built Clash binary with TUN support";
+    homepage = "https://github.com/Dreamacro/clash/releases/tag/premium/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ candyc1oud ];
+    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9501acb83143..5d4db6219f9a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3420,6 +3420,8 @@ with pkgs;
 
   clash-geoip = callPackage ../data/misc/clash-geoip { };
 
+  clash-premium = callPackage ../tools/networking/clash-premium { };
+
   clasp = callPackage ../tools/misc/clasp { };
 
   clevercsv = with python3Packages; toPythonApplication clevercsv;
