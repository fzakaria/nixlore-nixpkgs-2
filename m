From: "kostek001" <kostek0020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix .desktop permissions in brave-browser
Date: Sun, 01 Oct 2023 21:06:08 +0000
Message-ID: <258477.patch.e8e23987a508@nixpkgs.nixlore.dev>
In-Reply-To: <258477@nixpkgs.nixlore.dev>
References: <258477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258477/commits/e8e23987a50816715a30cb4c427d2ddada73032a
X-GitHub-Login: kostek001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/brave/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index c95b9d0f8d06..1123125df9e7 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -150,6 +150,9 @@ stdenv.mkDerivation rec {
       substituteInPlace $out/opt/brave.com/brave/default-app-block \
           --replace /opt/brave.com $out/opt/brave.com
 
+      # Fix permissions
+      chmod +x $out/share/applications/brave-browser.desktop
+
       # Correct icons location
       icon_sizes=("16" "24" "32" "48" "64" "128" "256")
 
