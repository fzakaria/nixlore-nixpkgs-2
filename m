From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nixos-install: build system using local nix store first
Date: Tue, 29 Jun 2021 23:50:04 +0000
Message-ID: <128698.patch.ac6b3596f427@nixpkgs.nixlore.dev>
In-Reply-To: <128698@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698/commits/ac6b3596f427392e4bc940b0d0cd47929ec13469
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build the flake twice to populate the local nix store with
all of the paths needed to do installation.
This is to avoid situations where `nix-build --store <path> --extra-substitutres auto?trusted=1`
errors on paths not being found in the local nix store.

See https://github.com/NixOS/nixpkgs/issues/126141 for more details.
---
 nixos/modules/installer/tools/nixos-install.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index ea9667995e13..d92901982ba6 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -147,6 +147,14 @@ if [[ -z $system ]]; then
     outLink="$tmpdir/system"
     if [[ -z $flake ]]; then
         echo "building the configuration in $NIXOS_CONFIG..."
+
+        # We build the flake twice to populate the local nix store with
+        # all of the paths needed to do installation.
+        # This is to avoid situations where `nix-build --store <path> --extra-substitutres auto?trusted=1`
+        # errors on paths not being found in the local nix store.
+        # See https://github.com/NixOS/nixpkgs/issues/126141 for more details.
+        nix-build --no-out-link "${extraBuildFlags[@]}" \
+            '<nixpkgs/nixos>' -A system -I "nixos-config=$NIXOS_CONFIG" "${verbosity[@]}"
         nix-build --out-link "$outLink" --store "$mountPoint" "${extraBuildFlags[@]}" \
             --extra-substituters "$sub" \
             '<nixpkgs/nixos>' -A system -I "nixos-config=$NIXOS_CONFIG" "${verbosity[@]}"
