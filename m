From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfsmaintenance: init at 0.5
Date: Fri, 01 Sep 2023 05:48:24 +0000
Message-ID: <252700.patch.ff86c05edb95@nixpkgs.nixlore.dev>
In-Reply-To: <252700@nixpkgs.nixlore.dev>
References: <252700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252700/commits/ff86c05edb95619cc9a552009f0d46c33d787abe
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/btrfsmaintenance/default.nix | 68 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/tools/misc/btrfsmaintenance/default.nix

diff --git a/pkgs/tools/misc/btrfsmaintenance/default.nix b/pkgs/tools/misc/btrfsmaintenance/default.nix
new file mode 100644
index 0000000000000..c40bc4a10f182
--- /dev/null
+++ b/pkgs/tools/misc/btrfsmaintenance/default.nix
@@ -0,0 +1,68 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, btrfs-progs
+, coreutils
+, findutils
+, gnugrep
+, gnused
+, makeWrapper
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "btrfsmaintenance";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "kdave";
+    repo = "btrfsmaintenance";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wD9AWOaYtCZqU2YIxO6vEDIHCNQBygvFzRHW3LOQRqk=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    btrfs-progs
+    coreutils
+    findutils
+    gnused
+    gnugrep
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 sysconfig.btrfsmaintenance "$out/etc/default/btrfsmaintenance"
+    install -dm755 "$out/"{usr/lib/systemd/system,usr/share/btrfsmaintenance}
+    install -Dm755 btrfs-*.sh btrfsmaintenance-{functions,refresh-cron.sh} README.md "$out/usr/share/btrfsmaintenance"
+    install -Dm644 *.service *.timer *.path "$out/usr/lib/systemd/system"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for f in $out/usr/share/btrfsmaintenance/*; do
+      substituteInPlace $f \
+        --replace "PATH=/sbin:/bin:/usr/sbin:/usr/bin" "" \
+        --replace "export PATH" "" \
+        --replace "$(dirname $(realpath "$0"))/btrfsmaintenance-functions" ". $out/usr/share/btrfsmaintenance/btrfsmaintenance-functions"
+
+      wrapProgram $f --prefix PATH : ${lib.makeBinPath finalAttrs.buildInputs}
+    done
+  '';
+
+  # Just a collection of scripts and systemd services
+  dontConfigure = true;
+  dontBuild = true;
+
+  meta = {
+    description = "A set of scripts supplementing the btrfs filesystem and aims to automate a few maintenance tasks";
+    homepage = "https://github.com/kdave/btrfsmaintenance";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0dce69e2545bc..dc0da5adb39b9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3551,6 +3551,8 @@ with pkgs;
 
   btrfs-heatmap = callPackage ../tools/filesystems/btrfs-heatmap { };
 
+  btrfsmaintenance = callPackage ../tools/misc/btrfsmaintenance { };
+
   bucklespring = bucklespring-x11;
   bucklespring-libinput = callPackage ../applications/audio/bucklespring { };
   bucklespring-x11 = callPackage ../applications/audio/bucklespring { legacy = true; };
