From: "Charlotte Van Petegem" <charlotte.vanpetegem@ugent.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-appservice-slack: fix build
Date: Thu, 06 Oct 2022 08:34:41 +0000
Message-ID: <194726.patch.7e84c4479939@nixpkgs.nixlore.dev>
In-Reply-To: <194726@nixpkgs.nixlore.dev>
References: <194726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194726/commits/7e84c4479939caa4644fe79843e1799a1f3c79d3
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
index a00d983e91bb..e365f09ca592 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
@@ -20,6 +20,7 @@ nodePackages.package.override {
   nativeBuildInputs = [ pkgs.makeWrapper ];
 
   postInstall = ''
+    npm run build
     makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-slack" \
     --add-flags "$out/lib/node_modules/matrix-appservice-slack/lib/app.js"
   '';
