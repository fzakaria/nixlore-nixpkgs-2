From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] castnow: wrap with ffmpeg
Date: Tue, 06 Jun 2023 15:41:57 +0000
Message-ID: <236297.patch.28d10f754393@nixpkgs.nixlore.dev>
In-Reply-To: <236297@nixpkgs.nixlore.dev>
References: <236297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236297/commits/28d10f7543938ccff3a6bed583591af388011d96
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for --tomp4.
---
 pkgs/development/node-packages/overrides.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 9326076818f6..27665af01e4c 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -137,6 +137,15 @@ final: prev: {
     meta = oldAttrs.meta // { broken = since "12"; };
   });
 
+  castnow = prev.castnow.override {
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+
+    postInstall = ''
+      wrapProgram "$out/bin/castnow" \
+          --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.ffmpeg ]}
+    '';
+  };
+
   eask = prev."@emacs-eask/cli".override {
     name = "eask";
   };
