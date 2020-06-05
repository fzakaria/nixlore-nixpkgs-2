From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests: transmission is now tested with apparmor
Date: Fri, 05 Jun 2020 10:02:43 +0000
Message-ID: <89532.patch.eafecc8d512b@nixpkgs.nixlore.dev>
In-Reply-To: <89532@nixpkgs.nixlore.dev>
References: <89532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89532/commits/eafecc8d512b1f920fe5881940b6f6952d2d5d28
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/transmission.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/transmission.nix b/nixos/tests/transmission.nix
index f4f2186be1ff..37c0352dcfb8 100644
--- a/nixos/tests/transmission.nix
+++ b/nixos/tests/transmission.nix
@@ -9,6 +9,8 @@ import ./make-test-python.nix ({ pkgs, ...} : {
 
     networking.firewall.allowedTCPPorts = [ 9091 ];
 
+    security.apparmor.enable = true;
+
     services.transmission.enable = true;
   };
 
