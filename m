From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] matrix-appservice-irc: fix tests
Date: Fri, 09 Dec 2022 02:46:49 +0000
Message-ID: <205234.patch.4d7661f10c2d@nixpkgs.nixlore.dev>
In-Reply-To: <205234@nixpkgs.nixlore.dev>
References: <205234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205234/commits/4d7661f10c2d7f6ab4022cfe6ce8cdc5f40e44af
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../matrix-appservice-irc/default.nix          | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
index 48f9b86fbf92..de90aaa02cdb 100644
--- a/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
+++ b/pkgs/servers/matrix-synapse/matrix-appservice-irc/default.nix
@@ -24,6 +24,24 @@ buildNpmPackage rec {
     python3
   ];
 
+  # Clean up test artifacts.
+  postCheck = ''
+    rm -r spec-db
+  '';
+
+  # We need the crypto SDK to be in place for tests...
+  preCheck = ''
+    rm -r node_modules/@matrix-org/matrix-sdk-crypto-nodejs
+    cp -r --no-preserve=mode ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs node_modules/@matrix-org/
+  '';
+
+  # ...but `npm pack` also checks its integrity/version...
+  preInstall = ''
+    touch node_modules/.package-lock.json
+    sed -i "s/0.1.0-beta.2/0.1.0-beta.1/g" node_modules/@matrix-org/matrix-sdk-crypto-nodejs/package.json
+  '';
+
+  # ...and we would rather symlink it in the end.
   postInstall = ''
     rm -rv $out/lib/node_modules/matrix-appservice-irc/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
     ln -sv ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs $out/lib/node_modules/matrix-appservice-irc/node_modules/@matrix-org/
