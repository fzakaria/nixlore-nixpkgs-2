From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests/pinnwand: use wait_for_open_port instead of direct sockstat call
Date: Thu, 29 Apr 2021 21:55:40 +0000
Message-ID: <121209.patch.b208338c3669@nixpkgs.nixlore.dev>
In-Reply-To: <121209@nixpkgs.nixlore.dev>
References: <121209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121209/commits/b208338c3669648f03e7dda5d4107e5e79993907
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pinnwand.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pinnwand.nix b/nixos/tests/pinnwand.nix
index dc8c2744a81f..0391c4133111 100644
--- a/nixos/tests/pinnwand.nix
+++ b/nixos/tests/pinnwand.nix
@@ -61,7 +61,7 @@ in
     client.wait_until_succeeds("ping -c1 server")
 
     # make sure pinnwand is listening
-    server.wait_until_succeeds("ss -lnp | grep ${toString port}")
+    server.wait_for_open_port(${toString port})
 
     # send the contents of /etc/machine-id
     response = client.succeed("steck paste /etc/machine-id")
