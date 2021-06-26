From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] Remove unneeded quotes
Date: Sat, 26 Jun 2021 23:34:01 +0000
Message-ID: <128262.patch.5a9c2b166156@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262/commits/5a9c2b166156f012bdeb9db253422569adc7adf8
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/aws-client-vpn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/aws-client-vpn/default.nix b/pkgs/applications/networking/aws-client-vpn/default.nix
index 9ba55e1cd7dc..71ac4e4cae56 100644
--- a/pkgs/applications/networking/aws-client-vpn/default.nix
+++ b/pkgs/applications/networking/aws-client-vpn/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
       patchPrefix $out/awsvpnclient "AWS VPN Client" createdump
       patchPrefix $out/awsvpnclient/Service ACVC.GTK.Service createdump
 
-      for prog in "$out/awsvpnclient/AWS VPN Client" "$out/awsvpnclient/Service/ACVC.GTK.Service"; do
+      for prog in $out/awsvpnclient/"AWS VPN Client" $out/awsvpnclient/Service/ACVC.GTK.Service; do
         wrapProgram "$prog" \
           --set LD_PRELOAD "${libredirect}/lib/libredirect.so" \
           --set NIX_REDIRECTS /opt/awsvpnclient=$out/awsvpnclient \
