From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/traefik: wait for first success
Date: Wed, 28 Jul 2021 19:41:36 +0000
Message-ID: <131867.patch.34add8ca5994@nixpkgs.nixlore.dev>
In-Reply-To: <131867@nixpkgs.nixlore.dev>
References: <131867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131867/commits/34add8ca5994dd594e1070ae93c0f503fd0661bc
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible fix for #115418
---
 nixos/tests/traefik.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/traefik.nix b/nixos/tests/traefik.nix
index f27f6e1e6d69..1d6c0a479ef6 100644
--- a/nixos/tests/traefik.nix
+++ b/nixos/tests/traefik.nix
@@ -74,6 +74,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     client.wait_for_unit("multi-user.target")
 
+    client.wait_until_succeeds("curl -sSf -H Host:nginx.traefik.test http://traefik/")
+
     with subtest("Check that a container can be reached via Traefik"):
         assert "Hello from NGINX" in client.succeed(
             "curl -sSf -H Host:nginx.traefik.test http://traefik/"
