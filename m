From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.coturn: wait_for_open_port
Date: Wed, 10 May 2023 19:14:23 +0000
Message-ID: <231148.patch.144ef637a6c9@nixpkgs.nixlore.dev>
In-Reply-To: <231148@nixpkgs.nixlore.dev>
References: <231148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231148/commits/144ef637a6c989943d81eddc2da5090a10514590
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/coturn.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/coturn.nix b/nixos/tests/coturn.nix
index 301b34b0da70..b44bf8d06e39 100644
--- a/nixos/tests/coturn.nix
+++ b/nixos/tests/coturn.nix
@@ -24,6 +24,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
       with subtest("works with static-auth-secret-file"):
           secretsfile.wait_for_unit("coturn.service")
+          secretsfile.wait_for_open_port(3478)
           secretsfile.succeed("grep 'some-very-secret-string' /run/coturn/turnserver.cfg")
           # Forbidden IP, fails:
           secretsfile.fail("${pkgs.coturn}/bin/turnutils_uclient -W some-very-secret-string 127.0.0.1 -DgX -e 127.0.0.1 -n 1 -c -y")
