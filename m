From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unifi: Adjust NixOS tests to 21.05
Date: Sat, 18 Dec 2021 12:05:03 +0000
Message-ID: <151178.patch.e000da59d455@nixpkgs.nixlore.dev>
In-Reply-To: <151178@nixpkgs.nixlore.dev>
References: <151178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151178/commits/e000da59d4553234f1868a47cafad1ab0f35225e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- increase virtualisation.memorySize
- use renamed option openPorts
- remove unsupported timeout in wait_until_succeeds

Co-authored-by: Zhaofeng Li <hello@zhaofeng.li>
---
 nixos/tests/unifi.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/unifi.nix b/nixos/tests/unifi.nix
index 34284811abfb..791848d22202 100644
--- a/nixos/tests/unifi.nix
+++ b/nixos/tests/unifi.nix
@@ -16,16 +16,17 @@ let
     };
 
     nodes.server = {
+      virtualisation.memorySize = 1024;
       services.unifi = {
         enable = true;
         unifiPackage = unifi;
-        openFirewall = false;
+        openPorts = false;
       };
     };
 
     testScript = ''
       server.wait_for_unit("unifi.service")
-      server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2", timeout=300)
+      server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2")
     '';
   };
 in with pkgs; {
