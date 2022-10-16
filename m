From: "Rhys Davies" <rhys@memes.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-appservice-irc: Compile typescript
Date: Sun, 16 Oct 2022 08:24:45 +0000
Message-ID: <196253.patch.8eda146bb2f7@nixpkgs.nixlore.dev>
In-Reply-To: <196253@nixpkgs.nixlore.dev>
References: <196253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196253/commits/8eda146bb2f723e72b28c73c7097664f62e0ddf5
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Rhys Davies <rhys@memes.nz>
---
 pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
index d76846bd2c4a..f8b0711f10bc 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
@@ -24,6 +24,9 @@ ourNodePackages.package.override {
   dontAutoPatchelf = true;
 
   postInstall = ''
+    # Compile typescript
+    npm run build
+
     makeWrapper '${nodejs}/bin/node' "$out/bin/matrix-appservice-irc" \
       --add-flags "$out/lib/node_modules/matrix-appservice-irc/app.js"
   '';
