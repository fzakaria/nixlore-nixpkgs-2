From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/unifi: inherit allowUnfree into test node
Date: Tue, 21 Feb 2023 22:17:14 +0000
Message-ID: <217576.patch.b3de583628bd@nixpkgs.nixlore.dev>
In-Reply-To: <217576@nixpkgs.nixlore.dev>
References: <217576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217576/commits/b3de583628bd60a89cfe3176cb98d9d3c1727b44
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mongodb is unfree, so the test won't run without this. we already allow
unfree to grab the unifi packages, so it's not even a big change.
---
 nixos/tests/unifi.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/unifi.nix b/nixos/tests/unifi.nix
index 9dc7e5d04bd5..d371bafd6965 100644
--- a/nixos/tests/unifi.nix
+++ b/nixos/tests/unifi.nix
@@ -16,6 +16,8 @@ let
     };
 
     nodes.server = {
+      nixpkgs.config = config;
+
       services.unifi = {
         enable = true;
         unifiPackage = unifi;
