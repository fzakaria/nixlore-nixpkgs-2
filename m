From: "Samir Hafez" <me@samirhafez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-language-server: Fails to start due to missing `prettier` dependency
Date: Wed, 09 Dec 2020 13:59:47 +0000
Message-ID: <106449.patch.449100b24a9d@nixpkgs.nixlore.dev>
In-Reply-To: <106449@nixpkgs.nixlore.dev>
References: <106449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106449/commits/449100b24a9db5f276b7ad066acc096d0918e836
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index c8694a46bd14..ea105b452ad5 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -258,5 +258,13 @@ let
         echo /var/lib/thelounge > $out/lib/node_modules/thelounge/.thelounge_home
       '';
     };
+
+    yaml-language-server = super.yaml-language-server.override {
+      nativeBuildInputs = [ pkgs.makeWrapper ];
+      postInstall = ''
+        wrapProgram "$out/bin/yaml-language-server" \
+        --prefix NODE_PATH : ${self.prettier}/lib/node_modules
+      '';
+    };
   };
 in self
