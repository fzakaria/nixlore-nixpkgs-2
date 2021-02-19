From: "Lucas Savva" <lucas@m1cr0man.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] nixos/acme: fix test config
Date: Fri, 19 Feb 2021 14:09:07 +0000
Message-ID: <113686.patch.6d3d8e6262ae@nixpkgs.nixlore.dev>
In-Reply-To: <113686@nixpkgs.nixlore.dev>
References: <113686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113686/commits/6d3d8e6262aef083682acbf70649052516ab2bc7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bfe07e21795685d023b0595d9305071f30e3d448)
---
 nixos/tests/acme.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 503d77f24f93..c6d393d91963 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -87,8 +87,8 @@ in import ./make-test-python.nix ({ lib, ... }: {
         '';
       in {
         security.acme.email = lib.mkForce email;
-        systemd.services."b.example.test".serviceConfig.preStart = testScript;
-        systemd.services."c.example.test".serviceConfig.preStart = testScript;
+        systemd.services."b.example.test".preStart = testScript;
+        systemd.services."c.example.test".preStart = testScript;
 
         services.nginx.virtualHosts."b.example.test" = (vhostBase pkgs) // {
           enableACME = true;
