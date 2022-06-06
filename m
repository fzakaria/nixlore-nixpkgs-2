From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.gatsby-cli: disable telemetry
Date: Mon, 06 Jun 2022 16:09:04 +0000
Message-ID: <176572.patch.37c946303185@nixpkgs.nixlore.dev>
In-Reply-To: <176572@nixpkgs.nixlore.dev>
References: <176572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176572/commits/37c9463031853998f3bce6abf85d2a6987da1c25
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like other tools in `nixpkgs`, disabling telemetry
https://www.gatsbyjs.com/docs/telemetry/
---
 pkgs/development/node-packages/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index aedc7f98f05b..9d2c3d635a15 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -162,6 +162,13 @@ final: prev: {
     buildInputs = [ final.node-pre-gyp ];
   };
 
+  gatsby-cli = prev.gatsby-cli.override {
+    postInstall = ''
+      wrapProgram $out/bin/gatsby \
+        --set GATSBY_TELEMETRY_DISABLED 1
+    '';
+  };
+
   git-ssb = prev.git-ssb.override (oldAttrs: {
     buildInputs = [ final.node-gyp-build ];
     meta = oldAttrs.meta // { broken = since "10"; };
