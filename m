From: "Jonathan Strickland" <djanatyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wit: init at 3.0.3b
Date: Wed, 11 Nov 2020 13:47:16 +0000
Message-ID: <103452.patch.83859589947a@nixpkgs.nixlore.dev>
In-Reply-To: <103452@nixpkgs.nixlore.dev>
References: <103452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103452/commits/83859589947a7b62c72edaf1524e3f613163f2e1
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/wit/default.nix | 37 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/misc/wit/default.nix

diff --git a/pkgs/tools/misc/wit/default.nix b/pkgs/tools/misc/wit/default.nix
new file mode 100644
index 000000000000..75ea54156518
--- /dev/null
+++ b/pkgs/tools/misc/wit/default.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchFromGitHub, ncurses, coreutils }:
+
+stdenv.mkDerivation rec {
+  pname = "wit";
+  version = "3.0.3b";
+
+  src = fetchFromGitHub {
+    owner = "Wiimm";
+    repo = "wiimms-iso-tools";
+    rev = "7f41a7f1edf2bd1698482cafe1b10f6b87b73da7";
+    sha256 = "1vhsi87vwjnmvnwjw8gnqqh9wishzcx885kwxm5j51zizl1mhqi9";
+  };
+
+  hardeningDisable = [ "format" ];
+  buildInputs = [ ncurses ];
+
+  postUnpack = ''
+    sourceRoot=''${sourceRoot}/project
+  '';
+
+  postPatch = ''
+    sed -ie 's|/usr/bin/env|${coreutils}/bin/env|' gen-template.sh
+    sed -ie 's|/usr/bin/env|${coreutils}/bin/env|' gen-text-file.sh
+  '';
+
+  installPhase = ''
+    install -Dm755 bin/wit bin/wdf bin/wtest bin/wwt -t $out/bin
+  '';
+
+  meta = with lib; {
+    description =
+      "Command line tools to extract, modify, and create Wii and GameCube ISO images and WBFS containers.";
+    homepage = "https://wit.wiimm.de/";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ djanatyn ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fde911a0a7c2..8d27b4b695dc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7994,6 +7994,8 @@ in
 
   wireguard-tools = callPackage ../tools/networking/wireguard-tools { };
 
+  wit = callPackage ../tools/misc/wit { };
+
   woff2 = callPackage ../development/web/woff2 { };
 
   woof = callPackage ../tools/misc/woof { };
