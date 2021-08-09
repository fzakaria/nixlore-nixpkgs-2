From: =?utf-8?q?F=C3=A9lix_Baylac-Jacqu=C3=A9?= <felix@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.pleroma: increase server memory size
Date: Mon, 09 Aug 2021 17:14:34 +0000
Message-ID: <133277.patch.60ef5d6ac950@nixpkgs.nixlore.dev>
In-Reply-To: <133277@nixpkgs.nixlore.dev>
References: <133277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133277/commits/60ef5d6ac950ef1975f57c2e5ceb9ef94206d3f8
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The server VM machine is sometimes OOMing, making the test flaky.
Increasing the memory size to 512MB fixes the issue.
---
 nixos/tests/pleroma.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
index aacd9e01eb17..c1973f88f5d3 100644
--- a/nixos/tests/pleroma.nix
+++ b/nixos/tests/pleroma.nix
@@ -202,6 +202,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
       security.pki.certificateFiles = [ "${tls-cert}/cert.pem" ];
       networking.extraHosts = hosts nodes;
       networking.firewall.enable = false;
+      virtualisation.memorySize = 512;
       environment.systemPackages = with pkgs; [
         provision-db
         provision-secrets
