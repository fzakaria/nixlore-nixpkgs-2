From: "Simone Ruffini" <simone.ruffini@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-one-mono: init at 1.2.0
Date: Fri, 28 Jul 2023 15:31:47 +0000
Message-ID: <245896.patch.26c3c43bb3e9@nixpkgs.nixlore.dev>
In-Reply-To: <245896@nixpkgs.nixlore.dev>
References: <245896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245896/commits/26c3c43bb3e9d97fc6611e73fdc774ef39884fe1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/data/fonts/intel-one-mono/default.nix

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
(cherry picked from commit 3dffd7185b4870613598def3b75b08c79c3c5166)
---
 pkgs/data/fonts/intel-one-mono/default.nix | 42 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/data/fonts/intel-one-mono/default.nix

diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
new file mode 100644
index 000000000000..4b85a5ef8892
--- /dev/null
+++ b/pkgs/data/fonts/intel-one-mono/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenvNoCC, fetchurl, unzip}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "intel-one-mono";
+  version = "1.2.0";
+
+  srcs = [
+    (fetchurl {
+      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/otf.zip";
+      sha256 = "sha256-VnXIaW77dRXvXB1Vr01xRQDMECltwzF/RMqGgAWnu5M=";
+     })
+    (fetchurl {
+      url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
+      sha256 = "sha256-kaz0DePeO8nvKVonYJhs5f2+ps/5Xo5psjg1hoxzaiU=";
+    })
+  ];
+
+  # Multiple packages are download in srcs folder
+  # -> need to specify where the unpack phase will `cd` into
+  # use the `srcs` folder as the Root of the unpack phase
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 -t $out/share/fonts/truetype/ ttf/*.ttf
+    install -Dm644 -t $out/share/fonts/opentype/ otf/*.otf
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Intel One Mono, an expressive monospaced font family that’s built with clarity, legibility, and the needs of developers in mind";
+    homepage = "https://github.com/intel/intel-one-mono";
+    changelog = "https://github.com/intel/intel-one-mono/releases/tag/V${version}";
+    license = licenses.ofl;
+    maintainers = [ maintainers.simoneruffini];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 089c41d33def..9fedfa2cac1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28318,6 +28318,8 @@ with pkgs;
     fonts = [ "Inconsolata" ];
   };
 
+  intel-one-mono = callPackage ../data/fonts/intel-one-mono {};
+
   input-fonts = callPackage ../data/fonts/input-fonts { };
 
   inriafonts = callPackage ../data/fonts/inriafonts { };
