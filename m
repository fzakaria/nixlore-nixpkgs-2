From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.keymap: Remove unnecessary sleep
Date: Mon, 02 Jan 2023 13:07:38 +0000
Message-ID: <208754.patch.068d27234811@nixpkgs.nixlore.dev>
In-Reply-To: <208754@nixpkgs.nixlore.dev>
References: <208754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208754/commits/068d27234811117c865599ea473e92d0771df3cd
X-GitHub-Login: github-actions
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

(cherry picked from commit 562431130592150c9910b1abd5019c16c6d6fcb0)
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
