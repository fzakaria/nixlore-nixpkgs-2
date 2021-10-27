From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_5_10_hardened.kernel: fix build
Date: Wed, 27 Oct 2021 14:18:48 +0000
Message-ID: <143168.patch.aa212ea3aa16@nixpkgs.nixlore.dev>
In-Reply-To: <143168@nixpkgs.nixlore.dev>
References: <143168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143168/commits/aa212ea3aa16cbf22355edd17307da4b3a73e7a1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically `patchShebangs scripts` conflicted with the hardened patch
which contained a change in `scripts/`. Moving that to `postPatch` fixes
the problem.

Failing Hydra build: https://hydra.nixos.org/build/156779678
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index d9a959c50bc9..302cc70666fc 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -125,8 +125,6 @@ let
         # (e.g. MODULE_SIG and SECURITY_LOCKDOWN_LSM need to be disabled).
         # See also https://kernelnewbies.org/BuildId
         sed -i Makefile -e 's|--build-id=[^ ]*|--build-id=none|'
-
-        patchShebangs scripts
       '';
 
       postPatch = ''
@@ -140,6 +138,8 @@ let
             --replace NIXOS_RANDSTRUCT_SEED \
             $(echo ${randstructSeed}${src} ${configfile} | sha256sum | cut -d ' ' -f 1 | tr -d '\n')
         fi
+
+        patchShebangs scripts
       '';
 
       configurePhase = ''
