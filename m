From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] 1password: install polkit file
Date: Mon, 02 Aug 2021 23:25:39 +0000
Message-ID: <132478.patch.0eb9e945a2fb@nixpkgs.nixlore.dev>
In-Reply-To: <132478@nixpkgs.nixlore.dev>
References: <132478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132478/commits/0eb9e945a2fb0b5fe4e5a4300a1ea1d84f79b1ef
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password-gui/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index 0803b495b2fa..cf07d3d5b0cc 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -86,6 +86,10 @@ stdenv.mkDerivation rec {
       substituteInPlace $out/share/applications/${pname}.desktop \
         --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'
 
+      # Polkit file
+      mkdir -p $out/share/polkit-1/actions
+      cp -a com.1password.1Password.policy $out/share/polkit-1/actions/
+
       # Icons
       cp -a resources/icons $out/share
 
