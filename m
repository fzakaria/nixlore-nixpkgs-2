From: "Andy Richardson" <andy.john.richardson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add parsec (WIP)
Date: Fri, 11 Jun 2021 10:05:36 +0000
Message-ID: <126581.patch.c45a0489fbe7@nixpkgs.nixlore.dev>
In-Reply-To: <126581@nixpkgs.nixlore.dev>
References: <126581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126581/commits/c45a0489fbe78efe281ac3f35a171382329b8480
X-GitHub-Login: andyrichardson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/parsec-gaming/default.nix            | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/applications/misc/parsec-gaming/default.nix

diff --git a/pkgs/applications/misc/parsec-gaming/default.nix b/pkgs/applications/misc/parsec-gaming/default.nix
new file mode 100644
index 000000000000..bbf2acc730a6
--- /dev/null
+++ b/pkgs/applications/misc/parsec-gaming/default.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchurl, dpkg }:
+
+with lib;
+
+stdenv.mkDerivation {
+  name = "parsec-gaming";
+  src = fetchurl {
+    url = "https://builds.parsecgaming.com/package/parsec-linux.deb";
+    sha256 = "1hfdzjd8qiksv336m4s4ban004vhv00cv2j461gc6zrp37s0fwhc";
+  };
+  phases = [ "buildPhase" ];
+  buildInputs = [ dpkg ];
+  buildPhase = ''
+    mkdir -p $out
+    dpkg-deb -x $src $out
+
+    # Fix desktop file
+    sed -i "s|/usr|$out|g" $out/usr/share/applications/parsecd.desktop
+
+    # dpkg-deb makes $out group-writable, which nix doesn't like
+    chmod 755 $out
+    mv $out/usr/* $out
+    rmdir $out/usr
+  '';
+  meta = {
+    description = "Remote desktop for work and gaming";
+    homepage = "https://parsec.app/";
+    license = licenses.unfree;
+    maintainers = with maintainers; [ offline ];
+    platforms = platforms.linux;
+  };
+};
