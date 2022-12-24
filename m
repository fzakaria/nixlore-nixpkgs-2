From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.keymap: Remove unnecessary sleep
Date: Sat, 24 Dec 2022 13:07:59 +0000
Message-ID: <207563.patch.562431130592@nixpkgs.nixlore.dev>
In-Reply-To: <207563@nixpkgs.nixlore.dev>
References: <207563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207563/commits/562431130592150c9910b1abd5019c16c6d6fcb0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When test-input-reader runs, it's standard input exists and will
be buffered, so by the time the file exists, the standard input
can already be written to.
I have no reason to believe that a terminal emulator would start
accepting input _after_ launching the command.
I've tested this for hours in a loop without a single failure or
timeout.
---
 nixos/tests/keymap.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index 40f4762bed83..0bde21093b0a 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -64,7 +64,6 @@ let
 
               # wait for reader to be ready
               machine.wait_for_file("${readyFile}")
-              machine.sleep(1)
 
               # send all keys
               for key in inputs:
