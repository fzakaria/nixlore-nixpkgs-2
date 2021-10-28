From: "pinn3" <iam@lacking.education>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.intelephense: set license to unfree
Date: Thu, 28 Oct 2021 02:43:30 +0000
Message-ID: <143281.patch.9a4a6a6af0e6@nixpkgs.nixlore.dev>
In-Reply-To: <143281@nixpkgs.nixlore.dev>
References: <143281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143281/commits/9a4a6a6af0e624a6c0d3a7433fd3ef0cdd54e88c
X-GitHub-Login: pinn3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/143281#issuecomment-953964054
https://github.com/NixOS/nixpkgs/pull/143281#issuecomment-953987445
---
 pkgs/development/node-packages/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
index 5a4107f3c27f..572db75dac28 100644
--- a/pkgs/development/node-packages/default.nix
+++ b/pkgs/development/node-packages/default.nix
@@ -170,6 +170,10 @@ let
       nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.psc-package self.pulp ];
     });
 
+    intelephense = super.intelephense.override {
+      meta.license = pkgs.lib.licenses.unfree;
+    };
+
     jsonplaceholder = super.jsonplaceholder.override (drv: {
       buildInputs = [ nodejs ];
       postInstall = ''
