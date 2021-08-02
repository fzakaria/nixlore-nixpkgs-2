From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Copy 1password polkit file using install
Date: Mon, 02 Aug 2021 23:25:40 +0000
Message-ID: <132478.patch.1fa5b5d2b2ee@nixpkgs.nixlore.dev>
In-Reply-To: <132478@nixpkgs.nixlore.dev>
References: <132478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132478/commits/1fa5b5d2b2ee6ee3cf701436f5423b85e4488033
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Daniël de Kok <me@github.danieldk.eu>
---
 pkgs/applications/misc/1password-gui/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index cf07d3d5b0cc..486fb6b5f9ce 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -87,8 +87,7 @@ stdenv.mkDerivation rec {
         --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
 
       # Polkit file
-      mkdir -p $out/share/polkit-1/actions
-      cp -a com.1password.1Password.policy $out/share/polkit-1/actions/
+      install -Dm 0644 -t $out/share/polkit-1/actions com.1password.1Password.policy
 
       # Icons
       cp -a resources/icons $out/share
