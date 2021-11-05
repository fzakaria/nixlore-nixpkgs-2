From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] google-compute-configs: init at 20211128.00
Date: Fri, 05 Nov 2021 16:22:24 +0000
Message-ID: <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
In-Reply-To: <144761@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761/commits/60d8f39f1c8546723b4e8a20519ed462aa3f4ee5
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-compute-guest-configs/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/tools/virtualization/google-compute-guest-configs/default.nix

diff --git a/pkgs/tools/virtualization/google-compute-guest-configs/default.nix b/pkgs/tools/virtualization/google-compute-guest-configs/default.nix
new file mode 100644
index 000000000000..008ae37c68dd
--- /dev/null
+++ b/pkgs/tools/virtualization/google-compute-guest-configs/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, lib, util-linux, fetchFromGitHub, bash, coreutils, ethtool, gnugrep, makeWrapper }:
+let
+  version = "20211028.00";
+in stdenv.mkDerivation {
+  inherit version;
+  pname = "guest-configs";
+
+  src = fetchFromGitHub {
+    owner = "GoogleCloudPlatform";
+    repo = "guest-configs";
+    rev = version;
+    sha256 = "sha256-0SRu6p/DsHNNI20mkXJitt/Ee5S2ooiy5hNmD+ndecM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/udev $out/bin
+
+    # allows to install the package in `services.udev.packages` in NixOS
+    cp -r "src/lib/udev/rules.d" $out/lib/udev
+    cp "src/lib/udev/google_nvme_id" $out/bin
+    cp "src/usr/bin/google_set_multiqueue" $out/bin
+
+    # sysctl snippets will be used by google-compute-config.nix
+    cp -r "src/etc/sysctl.d" $out
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    wrapProgram $out/bin/google_set_multiqueue \
+        --prefix "PATH" ":" "${lib.makeBinPath [ coreutils ethtool gnugrep ]}"
+
+    for rules in $out/lib/udev/*.rules; do
+      substituteInPlace "$rules" \
+        --replace /bin/sh "${bash}/bin/bash" \
+        --replace /bin/umount "${util-linux}/bin/umount" \
+        --replace /usr/bin/logger "${util-linux}/bin/logger"
+    done
+
+    patchShebangs $out/bin/*
+  '';
+
+  meta = with lib; {
+    description = "Linux Guest Environment for Google Compute Engine";
+    homepage = "https://github.com/GoogleCloudPlatform/guest-configs";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ mrkkrp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b84268ffec6..e51812a32fbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5831,6 +5831,8 @@ with pkgs;
 
   google-compute-guest-agent = callPackage ../tools/virtualization/google-compute-guest-agent { };
 
+  google-compute-guest-configs = callPackage ../tools/virtualization/google-compute-guest-configs { };
+
   google-fonts = callPackage ../data/fonts/google-fonts { };
 
   google-clasp = callPackage ../development/misc/google-clasp { };
