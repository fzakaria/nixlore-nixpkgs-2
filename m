From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/kde/kio-extras.nix
Date: Mon, 17 Jan 2022 19:44:54 +0000
Message-ID: <155405.patch.a2415efca6b4@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405/commits/a2415efca6b4405c7af24ff71009d28565b080f8
X-GitHub-Login: olegkapitonov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ElXreno <elxreno@gmail.com>
---
 pkgs/applications/kde/kio-extras.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kio-extras.nix b/pkgs/applications/kde/kio-extras.nix
index 82ecd193d1cf..29a3bdc97bb8 100644
--- a/pkgs/applications/kde/kio-extras.nix
+++ b/pkgs/applications/kde/kio-extras.nix
@@ -22,7 +22,8 @@ mkDerivation {
 
   # org.kde.kmtpd5 DBUS service launches kiod5 binary from kio derivation, not from kio-extras
   postInstall = ''
-    sed 's,Exec=.*,Exec=${kio}/libexec/kf5/kiod5,' "$out/share/dbus-1/services/org.kde.kmtpd5.service"
+    substituteInPlace $out/share/dbus-1/services/org.kde.kmtpd5.service \
+      --replace Exec=$out Exec=${kio}
   '';
 
   CXXFLAGS = [ "-I${ilmbase.dev}/include/OpenEXR" ];
