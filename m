From: "Anand Suresh" <anandsuresh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] improve documentation for `nix.settings.sandbox`
Date: Sat, 27 Aug 2022 21:28:27 +0000
Message-ID: <188541.patch.7b8d4dcc419c@nixpkgs.nixlore.dev>
In-Reply-To: <188541@nixpkgs.nixlore.dev>
References: <188541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188541/commits/7b8d4dcc419c8c42fe5423ad21d89968a646d5ce
X-GitHub-Login: anandsuresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "relaxed" option is not well documented. Thanks to @zimbatm for his insights.
---
 nixos/modules/services/misc/nix-daemon.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
index 965da197f30f..613d0f4d6d3d 100644
--- a/nixos/modules/services/misc/nix-daemon.nix
+++ b/nixos/modules/services/misc/nix-daemon.nix
@@ -509,10 +509,17 @@ in
                 will set up automatically for each build. This prevents impurities
                 in builds by disallowing access to dependencies outside of the Nix
                 store by using network and mount namespaces in a chroot environment.
+                
                 This is enabled by default even though it has a possible performance
                 impact due to the initial setup time of a sandbox for each build. It
                 doesn't affect derivation hashes, so changing this option will not
                 trigger a rebuild of packages.
+                
+                When set to "relaxed", this option permits derivations that set
+                <literal>__noChroot = true;</literal> to run outside of the sandboxed
+                environment. Exercise caution when using this mode of operation! It is
+                intended to be a quick hack when building with packages that are not
+                easily setup to be built reproducibly.
               '';
             };
 
