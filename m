From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add --arg supportedSystems '[builtins.currentSystem]'
Date: Mon, 11 Jul 2022 20:11:02 +0000
Message-ID: <181157.patch.60fbfadd5b14@nixpkgs.nixlore.dev>
In-Reply-To: <181157@nixpkgs.nixlore.dev>
References: <181157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181157/commits/60fbfadd5b14207ae6f851d1f43990904ab5dcb8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index d87dcdc3e84e..8e951611bbc0 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -1,11 +1,11 @@
 /* This file defines some basic smoke tests for cross compilation.
    Individual jobs can be tested by running:
 
-   $ nix-build pkgs/top-level/release-cross.nix -A <jobname>.<package>
+   $ nix-build pkgs/top-level/release-cross.nix -A <jobname>.<package> --arg supportedSystems '[builtins.currentSystem]'
 
    e.g.
 
-   $ nix-build pkgs/top-level/release-cross.nix -A crossMingw32.nixUnstable
+   $ nix-build pkgs/top-level/release-cross.nix -A crossMingw32.nixUnstable --arg supportedSystems '[builtins.currentSystem]'
 */
 
 { # The platforms *from* which we cross compile.
