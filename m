From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/alsa: Save state before sleep
Date: Sat, 25 Mar 2023 14:06:10 +0000
Message-ID: <223072.patch.414c40a7259d@nixpkgs.nixlore.dev>
In-Reply-To: <223072@nixpkgs.nixlore.dev>
References: <223072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223072/commits/414c40a7259d726b468735107235832e23814f0a
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On resume, something seems to reload the ALSA device state from disk.
Volume changes performed prior to suspending or hibernating the machine
are lost.
Save the device state before sleep, as it is already done before
shutdown. This way, the changes will be picked up when reloaded on
resume.
---
 nixos/modules/services/audio/alsa.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/audio/alsa.nix b/nixos/modules/services/audio/alsa.nix
index 155780199fd6..11321619822c 100644
--- a/nixos/modules/services/audio/alsa.nix
+++ b/nixos/modules/services/audio/alsa.nix
@@ -111,6 +111,10 @@ in
         };
       };
 
+    powerManagement.powerDownCommands = ''
+      ${alsa-utils}/sbin/alsactl store --ignore
+    '';
+
     services.actkbd = mkIf config.sound.mediaKeys.enable {
       enable = true;
       bindings = [
