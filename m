From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/traefik: wait for first success
Date: Sat, 14 Aug 2021 13:12:00 +0000
Message-ID: <134013.patch.a657d429c935@nixpkgs.nixlore.dev>
In-Reply-To: <134013@nixpkgs.nixlore.dev>
References: <134013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134013/commits/a657d429c9358f45a1c594e6723cf1c4e4268db6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

possible fix for #115418

(cherry picked from commit 34add8ca5994dd594e1070ae93c0f503fd0661bc)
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
