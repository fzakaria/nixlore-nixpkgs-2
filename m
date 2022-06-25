From: "Christian Burger" <christian@krikkel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release.nix: fixed commands in comment
Date: Sat, 25 Jun 2022 09:40:44 +0000
Message-ID: <178969.patch.e2610640c424@nixpkgs.nixlore.dev>
In-Reply-To: <178969@nixpkgs.nixlore.dev>
References: <178969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178969/commits/e2610640c424eb95b3a40f5a3f2908441ef19c58
X-GitHub-Login: christian-burger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed commands to execute tests were not working anymore.
---
 nixos/release.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index beafdf9ff5bc..543ab5b7d8a5 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -15,8 +15,8 @@ let
     (if stableBranch then "." else "pre") + "${toString nixpkgs.revCount}.${nixpkgs.shortRev}";
 
   # Run the tests for each platform.  You can run a test by doing
-  # e.g. ‘nix-build -A tests.login.x86_64-linux’, or equivalently,
-  # ‘nix-build tests/login.nix -A result’.
+  # e.g. ‘nix-build release.nix -A tests.login.x86_64-linux’,
+  # or equivalently, ‘nix-build tests/login.nix’.
   # See also nixosTests in pkgs/top-level/all-packages.nix
   allTestsForSystem = system:
     import ./tests/all-tests.nix {
