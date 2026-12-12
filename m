From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/networking: remove sleeps after stopping scripted virtual interfaces
Date: Sat, 12 Dec 2026 23:11:48 +0000
Message-ID: <601584.patch.c1a18042d150@nixpkgs.nixlore.dev>
In-Reply-To: <601584@nixpkgs.nixlore.dev>
References: <601584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601584/commits/c1a18042d15057ab6e0d565aeba1176241728a56
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212231148.tKed2wRQaET9MmbQFLE2fqyrrvwajdtmzPOtkW_ESqc@z>

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 nixos/tests/networking/networkd-and-scripted.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index ac0970728701..4ee27dc221c0 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1210,9 +1210,7 @@ let
       + lib.optionalString (!networkd) ''
         with subtest("Test interfaces' addresses clean up"):
             machine.succeed("systemctl stop network-addresses-tap0")
-            machine.sleep(10)
             machine.succeed("systemctl stop network-addresses-tun0")
-            machine.sleep(10)
             residue = machine.succeed("ip tuntap list | sort").strip()
             assert (
                 residue == targetList
@@ -1222,11 +1220,8 @@ let
 
         with subtest("Test interfaces clean up"):
             machine.succeed("systemctl stop tap0-netdev")
-            machine.sleep(10)
             machine.succeed("systemctl stop tun0-netdev")
-            machine.sleep(10)
             machine.succeed("systemctl stop tun1-netdev")
-            machine.sleep(10)
             residue = machine.succeed("ip tuntap list")
             assert (
                 residue == ""
