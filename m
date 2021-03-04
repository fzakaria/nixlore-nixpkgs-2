From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/php/fpm: make sure that extensions are actually loaded
Date: Thu, 04 Mar 2021 14:50:13 +0000
Message-ID: <115089.patch.70ac808b39ce@nixpkgs.nixlore.dev>
In-Reply-To: <115089@nixpkgs.nixlore.dev>
References: <115089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115089/commits/70ac808b39cecd4bcb67736d3befebc53ae9ca2a
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The phpinfo output from 127.0.0.1:80 only shows configuration options
and thus leads to false-positives.
---
 nixos/tests/php/fpm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 02ea51794749..3550116a2010 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -3,6 +3,8 @@ import ../make-test-python.nix ({pkgs, lib, php, ...}: {
   meta.maintainers = lib.teams.php.members;
 
   machine = { config, lib, pkgs, ... }: {
+    environment.systemPackages = [ php ];
+
     services.nginx = {
       enable = true;
 
@@ -50,5 +52,6 @@ import ../make-test-python.nix ({pkgs, lib, php, ...}: {
     # Check so we have database and some other extensions loaded
     for ext in ["json", "opcache", "pdo_mysql", "pdo_pgsql", "pdo_sqlite"]:
         assert ext in response, f"Missing {ext} extension"
+        machine.succeed(f'test -n "$(php -m | grep -i {ext})"')
   '';
 })
