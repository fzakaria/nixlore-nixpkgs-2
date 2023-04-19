From: "IndeedNotJames" <git@indeednotjames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.gitea: fix sshd race condition
Date: Wed, 19 Apr 2023 03:08:17 +0000
Message-ID: <226974.patch.254180d50895@nixpkgs.nixlore.dev>
In-Reply-To: <226974@nixpkgs.nixlore.dev>
References: <226974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226974/commits/254180d5089523bfe9011b510df13981b263296e
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/gitea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index 86d4fce37929..c38aad1f44ec 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -72,6 +72,7 @@ let
 
       server.wait_for_unit("gitea.service")
       server.wait_for_open_port(3000)
+      server.wait_for_open_port(22)
       server.succeed("curl --fail http://localhost:3000/")
 
       server.succeed(
