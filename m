From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/tests: small update nginx-http3 test
Date: Thu, 07 Jul 2022 13:12:53 +0000
Message-ID: <180519.patch.5fcb50d7202b@nixpkgs.nixlore.dev>
In-Reply-To: <180519@nixpkgs.nixlore.dev>
References: <180519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180519/commits/5fcb50d7202b5f18666026e22f67e2a1e1036c8f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f169a1af97b28a0835e6447873ff7e4d5f4041db)
---
 nixos/tests/nginx-http3.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/nginx-http3.nix b/nixos/tests/nginx-http3.nix
index edd0759464c8..319f6aac184a 100644
--- a/nixos/tests/nginx-http3.nix
+++ b/nixos/tests/nginx-http3.nix
@@ -70,6 +70,9 @@ in
   testScript = ''
     start_all()
 
+    server.wait_for_unit("nginx")
+    server.wait_for_open_port(443)
+
     # Check http connections
     client.succeed("curl --verbose --http3 https://acme.test | grep 'Hello World!'")
 
