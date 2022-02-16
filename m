From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geoipupdate: set version with ldflags
Date: Wed, 16 Feb 2022 08:47:55 +0000
Message-ID: <160295.patch.3a0afd5401cb@nixpkgs.nixlore.dev>
In-Reply-To: <160295@nixpkgs.nixlore.dev>
References: <160295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160295/commits/3a0afd5401cbd3f8a019399486b1bf8d09286e59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/geoipupdate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/geoipupdate/default.nix b/pkgs/applications/misc/geoipupdate/default.nix
index 4ac2fdc44a3a..26d729fe8a79 100644
--- a/pkgs/applications/misc/geoipupdate/default.nix
+++ b/pkgs/applications/misc/geoipupdate/default.nix
@@ -13,6 +13,8 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-S+CnIPoyGM7dEQICOIlAWBIC24Fyt7q+OY382evDgQc=";
 
+  ldflags = [ "-X main.version=${version}" ];
+
   doCheck = false;
 
   meta = with lib; {
