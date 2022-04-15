From: "GRBurst" <GRBurst@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] profile-sync-daemon-user: init at 4d067f2
Date: Fri, 15 Apr 2022 15:23:23 +0000
Message-ID: <168790.patch.0ca6375e06d7@nixpkgs.nixlore.dev>
In-Reply-To: <168790@nixpkgs.nixlore.dev>
References: <168790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168790/commits/0ca6375e06d7c8dcfbe474a3877b126ec5283f73
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: GRBurst <GRBurst@protonmail.com>
---
 .../misc/profile-sync-daemon-user/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/misc/profile-sync-daemon-user/default.nix

diff --git a/pkgs/tools/misc/profile-sync-daemon-user/default.nix b/pkgs/tools/misc/profile-sync-daemon-user/default.nix
new file mode 100644
index 000000000000..75edf52db51e
--- /dev/null
+++ b/pkgs/tools/misc/profile-sync-daemon-user/default.nix
@@ -0,0 +1,41 @@
+{ lib, stdenv, fetchFromGitHub, util-linux, coreutils }:
+
+stdenv.mkDerivation rec {
+  name = "profile-sync-daemon-user";
+
+  src = fetchFromGitHub {
+    owner = "Xervon";
+    repo = "profile-sync-daemon";
+    rev = "4d067f2";
+    sha256 = "1nslw3qqg1m6cpfv08ijpz1hnlmsd8i75pqws6lr1hpjqllz3ad4";
+  };
+
+  installPhase = ''
+    PREFIX=\"\" DESTDIR=$out make install
+    substituteInPlace $out/bin/profile-sync-daemon \
+      --replace "/usr/" "$out/" \
+      --replace "sudo " "/run/wrappers/bin/sudo "
+    # $HOME detection fails (and is unnecessary)
+    sed -i '/^HOME/d' $out/bin/profile-sync-daemon
+    substituteInPlace $out/bin/psd-overlay-helper \
+      --replace "PATH=/usr/bin:/bin" "PATH=${util-linux.bin}/bin:${coreutils}/bin" \
+      --replace "sudo " "/run/wrappers/bin/sudo "
+  '';
+
+  meta = with lib; {
+    description = "Syncs browser profile dirs to RAM";
+    longDescription = ''
+      Profile-sync-daemon (psd) is a tiny pseudo-daemon designed to manage your
+      browser's profile in tmpfs and to periodically sync it back to your
+      physical disc (HDD/SSD). This is accomplished via a symlinking step and
+      an innovative use of rsync to maintain back-up and synchronization
+      between the two. One of the major design goals of psd is a completely
+      transparent user experience.
+    '';
+    homepage = "https://github.com/Xervon/profile-sync-daemon";
+    downloadPage = "https://github.com/Xervon/profile-sync-daemon/releases";
+    license = licenses.mit;
+    maintainers = [ maintainers.grburst ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bb6b6c348b1..ccd9b7d7eec0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9145,6 +9145,8 @@ with pkgs;
 
   profile-sync-daemon = callPackage ../tools/misc/profile-sync-daemon { };
 
+  profile-sync-daemon-user = callPackage ../tools/misc/profile-sync-daemon-user { };
+
   projectlibre = callPackage ../applications/misc/projectlibre {
     jre = jre8;
     jdk = jdk8;
