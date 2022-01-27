From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/kde/kio-extras.nix
Date: Thu, 27 Jan 2022 10:03:33 +0000
Message-ID: <156981.patch.5a7d5dcf872c@nixpkgs.nixlore.dev>
In-Reply-To: <156981@nixpkgs.nixlore.dev>
References: <156981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156981/commits/5a7d5dcf872cd268f269a73cc0684a5753c0c653
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: ElXreno <elxreno@gmail.com>
(cherry picked from commit a2415efca6b4405c7af24ff71009d28565b080f8)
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
