From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cifs-utils: fix CVE-2021-20208
Date: Sat, 01 May 2021 07:37:34 +0000
Message-ID: <121366.patch.79b29fbde835@nixpkgs.nixlore.dev>
In-Reply-To: <121366@nixpkgs.nixlore.dev>
References: <121366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121366/commits/79b29fbde8358be601db25ef3106aa989148af2d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.samba.org/archive/samba-technical/2021-April/136467.html
---
 pkgs/os-specific/linux/cifs-utils/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/cifs-utils/default.nix b/pkgs/os-specific/linux/cifs-utils/default.nix
index d48e541abfe7..00ffb081bf7c 100644
--- a/pkgs/os-specific/linux/cifs-utils/default.nix
+++ b/pkgs/os-specific/linux/cifs-utils/default.nix
@@ -20,12 +20,17 @@ stdenv.mkDerivation rec {
       url = "https://attachments.samba.org/attachment.cgi?id=16148";
       sha256 = "1xw3d11wb1l8a89jhdp6hhy987nq0gafxfhx5jdhcc5nazahc7s4";
     })
+    (fetchpatch {
+      name = "CVE-2021-20208.patch";
+      url = "https://attachments.samba.org/attachment.cgi?id=16477";
+      sha256 = "1nic669fa65r845pxfb6lmfs78g7aqbaz86r0axm332inb60hj10";
+    })
   ];
 
   makeFlags = [ "root_sbindir=$(out)/sbin" ];
 
   meta = with stdenv.lib; {
-    homepage = "http://www.samba.org/linux-cifs/cifs-utils/";
+    homepage = "https://wiki.samba.org/index.php/LinuxCIFS_utils";
     description = "Tools for managing Linux CIFS client filesystems";
     platforms = platforms.linux;
     license = licenses.lgpl3;
