From: "Gabriel Simmer" <g@gmem.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/n8n: add test for webhookUrl configuration
Date: Wed, 05 Jul 2023 22:17:11 +0000
Message-ID: <241783.patch.4656163a04a1@nixpkgs.nixlore.dev>
In-Reply-To: <241783@nixpkgs.nixlore.dev>
References: <241783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241783/commits/4656163a04a17f43b5ae9e338c944bc1c9848ce9
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/n8n.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
index 771296bf37a5..0a12192d5c71 100644
--- a/nixos/tests/n8n.nix
+++ b/nixos/tests/n8n.nix
@@ -1,6 +1,7 @@
 import ./make-test-python.nix ({ lib, ... }:
 let
   port = 5678;
+  webhookUrl = "http://example.com";
 in
 {
   name = "n8n";
@@ -11,6 +12,7 @@ in
     {
       services.n8n = {
         enable = true;
+        webhookUrl = webhookUrl;
       };
     };
 
@@ -18,5 +20,6 @@ in
     machine.wait_for_unit("n8n.service")
     machine.wait_for_console_text("Editor is now accessible via")
     machine.succeed("curl --fail -vvv http://localhost:${toString port}/")
+    machine.succeed("grep -qF ${webhookUrl} /etc/systemd/system/n8n.service")
   '';
 })
