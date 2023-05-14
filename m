From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-one-mono: init at 1.0.0
Date: Sun, 14 May 2023 04:06:19 +0000
Message-ID: <231784.patch.00a845e3ac40@nixpkgs.nixlore.dev>
In-Reply-To: <231784@nixpkgs.nixlore.dev>
References: <231784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231784/commits/00a845e3ac4004c38827d51542a1a060d211c9ad
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  7 ++++
 pkgs/data/fonts/intel-one-mono/default.nix | 46 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 55 insertions(+)
 create mode 100644 pkgs/data/fonts/intel-one-mono/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca9919f46729..d585b4203482 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4121,6 +4121,13 @@
       fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16";
     }];
   };
+  dpc = {
+    name = "Dawid Ciężarkiewicz";
+    email = "dpc@dpc.pw";
+    matrix = "@dpc:matrix.org";
+    github = "dpc";
+    githubId = 9209;
+  };
   DPDmancul = {
     name = "Davide Peressoni";
     email = "davide.peressoni@tuta.io";
diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
new file mode 100644
index 000000000000..e6645570824a
--- /dev/null
+++ b/pkgs/data/fonts/intel-one-mono/default.nix
@@ -0,0 +1,46 @@
+{ lib, stdenvNoCC, fetchurl, unzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "intel-one-mono";
+  version = "1.0.0";
+
+  # v1.0.0 tag actually doesn't have any files, so using release archives
+  srcs = [
+    (fetchurl {
+      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/otf.zip";
+      sha256 = "sha256-RxvLuWZiX4ojjw1jjLyWIqwW1RMGShJBlnmPYrxMgaw=";
+    })
+    (fetchurl {
+      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
+      sha256 = "sha256-skcETQOniKCHhfaj9RKOHxvDKmC93Aj9cudLG7K83bE=";
+    })
+  ];
+
+
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  unpackCmd = ''
+    for src in $srcs; do
+      unzip -o $src -d src
+    done
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 -t $out/share/fonts/truetype/ ttf/*.ttf
+    install -Dm644 -t $out/share/fonts/opentype/ otf/*.otf
+    runHook postInstall
+  '';
+
+
+  meta = with lib; {
+    description = "Intel One Mono Typeface";
+    homepage = "https://github.com/intel/intel-one-mono";
+    changelog = "https://github.com/intel/intel-one-mono/releases/tag/V${version}";
+    license = licenses.ofl;
+    maintainers = [ maintainers.dpc ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cf08b721f0d..e6207930f575 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28167,6 +28167,8 @@ with pkgs;
 
   input-fonts = callPackage ../data/fonts/input-fonts { };
 
+  intel-one-mono = callPackage ../data/fonts/intel-one-mono { };
+
   inriafonts = callPackage ../data/fonts/inriafonts { };
 
   iosevka = callPackage ../data/fonts/iosevka { };
