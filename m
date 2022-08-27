From: "Anand Suresh" <anandsuresh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fixes to address failing tests
Date: Sat, 27 Aug 2022 21:28:28 +0000
Message-ID: <188541.patch.82bf48c628e1@nixpkgs.nixlore.dev>
In-Reply-To: <188541@nixpkgs.nixlore.dev>
References: <188541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188541/commits/82bf48c628e1b165d3ce6006fef5254a8063b4a1
X-GitHub-Login: anandsuresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-daemon.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 613d0f4d6d3d..7e75b8c3cb78 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -509,17 +509,17 @@ in
                 will set up automatically for each build. This prevents impurities
                 in builds by disallowing access to dependencies outside of the Nix
                 store by using network and mount namespaces in a chroot environment.
-                
+
                 This is enabled by default even though it has a possible performance
                 impact due to the initial setup time of a sandbox for each build. It
                 doesn't affect derivation hashes, so changing this option will not
                 trigger a rebuild of packages.
-                
+
                 When set to "relaxed", this option permits derivations that set
-                <literal>__noChroot = true;</literal> to run outside of the sandboxed
-                environment. Exercise caution when using this mode of operation! It is
-                intended to be a quick hack when building with packages that are not
-                easily setup to be built reproducibly.
+                `__noChroot = true;` to run outside of the sandboxed environment.
+                Exercise caution when using this mode of operation! It is intended to
+                be a quick hack when building with packages that are not easily setup
+                to be built reproducibly.
               '';
             };
 
