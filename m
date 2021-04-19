From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: fix privacy breach
Date: Mon, 19 Apr 2021 11:45:27 +0000
Message-ID: <119861.patch.2796cfa5f085@nixpkgs.nixlore.dev>
In-Reply-To: <119861@nixpkgs.nixlore.dev>
References: <119861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119861/commits/2796cfa5f0851c54cb0fba68c356e89a9afb7622
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream sources provide links to online documentation with Google Analytics
marker.
---
 pkgs/development/tools/gopls/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/tools/gopls/default.nix b/pkgs/development/tools/gopls/default.nix
index 1617900acee7..892c0a768c7d 100644
--- a/pkgs/development/tools/gopls/default.nix
+++ b/pkgs/development/tools/gopls/default.nix
@@ -10,6 +10,11 @@ buildGoModule rec {
     sha256 = "0hbfxdsbfz044vw8zp223ni6m7gcwqpff4xpjiqmihhgga5849lf";
   };
 
+  # Fix privacy breach.
+  postPatch = ''
+    find -type f | xargs sed -i 's/utm_source=gopls//g'
+  '';
+
   modRoot = "gopls";
   vendorSha256 = "0r9bffgi9ainqrl4kraqy71rgwdfcbqmv3srs12h3xvj0w5ya5rz";
 
