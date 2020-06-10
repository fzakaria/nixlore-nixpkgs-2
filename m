From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thelounge: re-apply 'write out default path'
Date: Wed, 10 Jun 2020 16:26:36 +0000
Message-ID: <90069.patch.2d92ecf84ccf@nixpkgs.nixlore.dev>
In-Reply-To: <90069@nixpkgs.nixlore.dev>
References: <90069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90069/commits/2d92ecf84ccfdd81a6a3a35ca2732cb27ed34446
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

restores part of df2f8d915051d3d494ba7cb572c66c84bef84dcf
after 6602f87384eb0e6f8caf0a23eca48f896fedb8b7
---
 pkgs/development/node-packages/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 7ff3db8894ec..4b0d4ac92cae 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -160,6 +160,9 @@ let
 
     thelounge = super.thelounge.override {
       buildInputs = [ self.node-pre-gyp ];
+      postInstall = ''
+        echo /var/lib/thelounge > $out/lib/node_modules/thelounge/.thelounge_home
+      '';
     };
   };
 in self
