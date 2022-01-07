From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] [TMP] nixosTests.pulseaudio: disable aplay (broken?)
Date: Fri, 07 Jan 2022 23:21:31 +0000
Message-ID: <153916.patch.ff6343944183@nixpkgs.nixlore.dev>
In-Reply-To: <153916@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916/commits/ff6343944183191b662c869359fdce8977943a11
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/pulseaudio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index bc78d007fcbd..1ff53260b97d 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -13,7 +13,7 @@ let
           pkgs.writeScriptBin key ''
             set -euxo pipefail
             ${sox}/bin/play ${testFile}
-            ${sox}/bin/sox ${testFile} -t wav - | ${alsa-utils}/bin/aplay
+            # ${sox}/bin/sox ${testFile} -t wav - | ${alsa-utils}/bin/aplay
             touch /tmp/${key}_success
           '';
 
