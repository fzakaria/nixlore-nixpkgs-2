From: "Marc 'risson' Schmitt" <marc.schmitt@risson.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] nixos/tests: openssh: fix pam limits config
Date: Sun, 29 Nov 2020 05:06:06 +0000
Message-ID: <105319.patch.1c206a168df0@nixpkgs.nixlore.dev>
In-Reply-To: <105319@nixpkgs.nixlore.dev>
References: <105319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105319/commits/1c206a168df09cb48feb6692abbcffd5d8a266d2
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marc 'risson' Schmitt <marc.schmitt@risson.space>
---
 nixos/tests/openssh.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index aeb3e2e8b144..b12aceee2fcc 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -15,8 +15,9 @@ in {
 
       {
         services.openssh.enable = true;
-        security.pam.services.sshd.modules.limits =
-          [ { domain = "*"; item = "memlock"; type = "-"; value = 1024; } ];
+        security.pam.services.sshd.modules.limits.openssh = {
+          domain = "*"; item = "memlock"; type = "-"; value = 1024;
+        };
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilPublicKey
         ];
@@ -27,8 +28,9 @@ in {
 
       {
         services.openssh = { enable = true; startWhenNeeded = true; };
-        security.pam.services.sshd.modules.limits =
-          [ { domain = "*"; item = "memlock"; type = "-"; value = 1024; } ];
+        security.pam.services.sshd.modules.limits.openssh = {
+          domain = "*"; item = "memlock"; type = "-"; value = 1024;
+        };
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilPublicKey
         ];
