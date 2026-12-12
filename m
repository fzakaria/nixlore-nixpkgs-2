From: "Josef Hofer" <me@jhofer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/installer: bind clevis tpm2 pin to a PCR
Date: Sat, 12 Dec 2026 22:32:25 +0000
Message-ID: <601558.patch.4f1a30161335@nixpkgs.nixlore.dev>
In-Reply-To: <601558@nixpkgs.nixlore.dev>
References: <601558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601558/commits/4f1a30161335bda52f97baed19db5d4fe62ce15f
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/installer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 81ce6cea3459..0aa9bd95e2bf 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -207,14 +207,14 @@ let
           with subtest("Create the Clevis secret with Tang"):
                installer.systemctl("start network-online.target")
                installer.wait_for_unit("network-online.target")
-               installer.succeed('echo -n password | clevis encrypt sss \'{"t": 2, "pins": {"tpm2": {}, "tang": {"url": "http://192.168.1.2"}}}\' -y > /mnt/etc/nixos/clevis-secret.jwe')''
+               installer.succeed('echo -n password | clevis encrypt sss \'{"t": 2, "pins": {"tpm2": {"pcr_ids": "0"}, "tang": {"url": "http://192.168.1.2"}}}\' -y > /mnt/etc/nixos/clevis-secret.jwe')''
       }
 
       ${optionalString clevisAskpassTest ''
         with subtest("Bind Clevis to LUKS header"):
              installer.systemctl("start network-online.target")
              installer.wait_for_unit("network-online.target")
-             installer.succeed("echo -n password | clevis luks bind -y -k - -d /dev/vda3 sss '{\"t\": 2, \"pins\": {\"tpm2\": {}, \"tang\": {\"url\": \"http://192.168.1.2\"}}}'")
+             installer.succeed("echo -n password | clevis luks bind -y -k - -d /dev/vda3 sss '{\"t\": 2, \"pins\": {\"tpm2\": {\"pcr_ids\": \"0\"}, \"tang\": {\"url\": \"http://192.168.1.2\"}}}'")
       ''}
 
       ${optionalString clevisFallbackTest ''
