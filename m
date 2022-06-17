From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/fcitx: disable
Date: Fri, 17 Jun 2022 18:26:09 +0000
Message-ID: <178054.patch.10f94a3ab97b@nixpkgs.nixlore.dev>
In-Reply-To: <178054@nixpkgs.nixlore.dev>
References: <178054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178054/commits/10f94a3ab97bea29df5843fbb6053743113a1793
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It never worked on 21.11 and still does not:
https://hydra.nixos.org/job/nixos/release-21.11/nixos.tests.fcitx.x86_64-linux/all
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.fcitx.x86_64-linux/all
and it frequently makes big channels wait (same on aarch64-linux).

(cherry picked from commit 7e2a357edbea07debf27703d713c900fc6e8654c)
---
 nixos/tests/fcitx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/fcitx/default.nix b/nixos/tests/fcitx/default.nix
index 78b322d351d3..c132249fcb24 100644
--- a/nixos/tests/fcitx/default.nix
+++ b/nixos/tests/fcitx/default.nix
@@ -5,6 +5,7 @@ import ../make-test-python.nix (
     # copy_from_host works only for store paths
     rec {
         name = "fcitx";
+        meta.broken = true; # takes hours to time out since October 2021
         nodes.machine =
         {
           pkgs,
