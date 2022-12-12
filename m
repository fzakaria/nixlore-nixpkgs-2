From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/botamusique: allow syscalls in the @resources group
Date: Mon, 12 Dec 2022 15:08:32 +0000
Message-ID: <205788.patch.3f85bbafcb38@nixpkgs.nixlore.dev>
In-Reply-To: <205788@nixpkgs.nixlore.dev>
References: <205788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205788/commits/3f85bbafcb38465a38ee5641c123173191ae9201
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calls to ffmpeg from botamusique require the `set_mempolicy` syscall.

Fixes: #205702
(cherry picked from commit d6f4f4584ae5f04c4f5caf7574106025b34ab883)
---
 nixos/modules/services/audio/botamusique.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/botamusique.nix b/nixos/modules/services/audio/botamusique.nix
index 4cd900f945c8..5d3f7db12bc9 100644
--- a/nixos/modules/services/audio/botamusique.nix
+++ b/nixos/modules/services/audio/botamusique.nix
@@ -103,9 +103,8 @@ in
         StateDirectory = "botamusique";
         SystemCallArchitectures = "native";
         SystemCallFilter = [
-          "@system-service"
+          "@system-service @resources"
           "~@privileged"
-          "~@resources"
         ];
         UMask = "0077";
         WorkingDirectory = "/var/lib/botamusique";
