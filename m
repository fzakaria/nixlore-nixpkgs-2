From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/jitsi-meet: remove grep for successfull health check
Date: Wed, 20 Jul 2022 09:56:05 +0000
Message-ID: <182190.patch.99d0f07d751d@nixpkgs.nixlore.dev>
In-Reply-To: <182190@nixpkgs.nixlore.dev>
References: <182190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182190/commits/99d0f07d751dd3d1d37f1e32b1e7b3630a58d7a6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaict, it doesn't log this anymore after https://github.com/jitsi/jitsi-videobridge/pull/1188

(cherry picked from commit 729764a32d6569e692e44620bd98b552a9f72c33)
---
 nixos/tests/jitsi-meet.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/jitsi-meet.nix b/nixos/tests/jitsi-meet.nix
index 41d53bc73800..c39cd19e1f0a 100644
--- a/nixos/tests/jitsi-meet.nix
+++ b/nixos/tests/jitsi-meet.nix
@@ -33,9 +33,6 @@ import ./make-test-python.nix ({ pkgs, ... }: {
     server.wait_for_unit("nginx.service")
     server.wait_for_unit("prosody.service")
 
-    server.wait_until_succeeds(
-        "journalctl -b -u jitsi-videobridge2 -o cat | grep -q 'Performed a successful health check'"
-    )
     server.wait_until_succeeds(
         "journalctl -b -u prosody -o cat | grep -q 'Authenticated as focus@auth.server'"
     )
