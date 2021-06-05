From: "Mewp" <github@mewp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: Remove an incorrect assertion from tests
Date: Sat, 05 Jun 2021 08:43:32 +0000
Message-ID: <125770.patch.b00bcf21abc3@nixpkgs.nixlore.dev>
In-Reply-To: <125770@nixpkgs.nixlore.dev>
References: <125770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125770/commits/b00bcf21abc392ecb1d93bd49f7a5ffbc8524ecf
X-GitHub-Login: Mewp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 3a2e0c36e79cecaf196cbea23e75e74710140ea4 has removed
`--reuse-key` from default renew options, yet the tests still expected
keys not to change. This assertion is now removed, as they are supposed
to change on each renew/change.
---
 nixos/tests/acme.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 6f98b0da3780..fe8c4af3ea21 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -392,14 +392,11 @@ in import ./make-test-python.nix ({ lib, ... }: {
           # Check the key hash before and after adding an alias. It should not change.
           # The previous test reverts the ed384 change
           webserver.wait_for_unit("acme-finished-a.example.test.target")
-          keyhash_old = webserver.succeed("md5sum /var/lib/acme/a.example.test/key.pem")
           switch_to(webserver, "nginx-aliases")
           webserver.wait_for_unit("acme-finished-a.example.test.target")
           check_issuer(webserver, "a.example.test", "pebble")
           check_connection(client, "a.example.test")
           check_connection(client, "b.example.test")
-          keyhash_new = webserver.succeed("md5sum /var/lib/acme/a.example.test/key.pem")
-          assert keyhash_old == keyhash_new
 
       with subtest("Can request certificates for vhost + aliases (apache-httpd)"):
           try:
