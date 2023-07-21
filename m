From: "TarCV" <tarcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mullvad.openvpn-mullvad: Fix postPatch
Date: Fri, 21 Jul 2023 09:38:58 +0000
Message-ID: <244642.patch.e8e49ab1a3bb@nixpkgs.nixlore.dev>
In-Reply-To: <244642@nixpkgs.nixlore.dev>
References: <244642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244642/commits/e8e49ab1a3bb3654c21b81ba2dc7dd6a1704d030
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e960a6c18dcd4dc5789e47a01cb98b565dc12e3)
---
 pkgs/applications/networking/mullvad/openvpn.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
index 95562ad46cad..c4ed6e3f6c97 100644
--- a/pkgs/applications/networking/mullvad/openvpn.nix
+++ b/pkgs/applications/networking/mullvad/openvpn.nix
@@ -90,7 +90,9 @@ openvpn.overrideAttrs (oldAttrs:
         sha256 = "sha256-Via62wKVfMWHTmO7xIXXO7b5k0KYHs1D0JVg3qnXkeM=";
       })
     ];
-    postPatch = oldAttrs.postPatch or [ ] ++ [ "rm ./configure" ];
+    postPatch = oldAttrs.postPatch or "" + ''
+      rm ./configure
+    '';
 
     meta = oldAttrs.meta or { } // {
       description = "OpenVPN with Mullvad-specific patches applied";
