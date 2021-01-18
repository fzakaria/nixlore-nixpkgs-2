From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/tests: remove unnecessary config argument from nomad test
Date: Mon, 18 Jan 2021 13:42:43 +0000
Message-ID: <109761.patch.bdc00d6c9eb1@nixpkgs.nixlore.dev>
In-Reply-To: <109761@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761/commits/bdc00d6c9eb1dae4c5489e97779eb9dd49b00677
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nomad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nomad.nix b/nixos/tests/nomad.nix
index f23d65580840..d6460efa8901 100644
--- a/nixos/tests/nomad.nix
+++ b/nixos/tests/nomad.nix
@@ -2,7 +2,7 @@ import ./make-test-python.nix (
   { lib, ... }: {
     name = "nomad";
     nodes = {
-      server = { config, pkgs, lib, ... }: {
+      server = { pkgs, lib, ... }: {
         networking = {
           interfaces.eth1.ipv4.addresses = lib.mkOverride 0 [{
             address = "192.168.1.1";
