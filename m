From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! hotel: init at 0.8.7
Date: Tue, 15 Sep 2020 15:35:50 +0000
Message-ID: <98049.patch.66d4d0cff73d@nixpkgs.nixlore.dev>
In-Reply-To: <98049@nixpkgs.nixlore.dev>
References: <98049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98049/commits/66d4d0cff73dc820cd552242c3dc4ec08edc6662
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/hotel/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/cluster/hotel/default.nix b/pkgs/applications/networking/cluster/hotel/default.nix
index ea08d4b67f55..7c2987578bfc 100644
--- a/pkgs/applications/networking/cluster/hotel/default.nix
+++ b/pkgs/applications/networking/cluster/hotel/default.nix
@@ -14,6 +14,9 @@ let
   myHotel = hotel.overrideAttrs(oa: oa // {
     preRebuild = ''
       ${nodejs}/bin/node node_modules/babel-cli/bin/babel.js src -d lib --copy-files --ignore src/app
+
+      # Needed but fails
+      ${nodejs}/bin/node node_modules/webpack/bin/webpack.js --config webpack.prod.js
     '';
   });
 
