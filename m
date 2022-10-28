From: "Cleeyv" <cleeyv@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/jibri: remove grep for obsolete videobridge health check
Date: Fri, 28 Oct 2022 16:06:36 +0000
Message-ID: <198303.patch.6873292f43bf@nixpkgs.nixlore.dev>
In-Reply-To: <198303@nixpkgs.nixlore.dev>
References: <198303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198303/commits/6873292f43bf55e77d0f1a522c0f83d1fc6b462b
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already fixed earlier this year in the jitsi-meet test by @ajs124
https://github.com/NixOS/nixpkgs/commit/729764a32d6569e692e44620bd98b552a9f72c33
---
 nixos/tests/jibri.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/jibri.nix b/nixos/tests/jibri.nix
index 223120cdb229..45e30af9a9a5 100644
--- a/nixos/tests/jibri.nix
+++ b/nixos/tests/jibri.nix
@@ -34,9 +34,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     machine.wait_for_unit("prosody.service")
     machine.wait_for_unit("jibri.service")
 
-    machine.wait_until_succeeds(
-        "journalctl -b -u jitsi-videobridge2 -o cat | grep -q 'Performed a successful health check'", timeout=30
-    )
     machine.wait_until_succeeds(
         "journalctl -b -u prosody -o cat | grep -q 'Authenticated as focus@auth.machine'", timeout=31
     )
