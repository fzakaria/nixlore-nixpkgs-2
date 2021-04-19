From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] maintainers/scripts/oci: make scripts fail on error
Date: Mon, 19 Apr 2021 10:46:00 +0000
Message-ID: <119856.patch.c655cdb53639@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856/commits/c655cdb53639febca043b56ce022f510b1bc6814
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/oci/create-image.sh | 2 ++
 nixos/maintainers/scripts/oci/upload-image.sh | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/maintainers/scripts/oci/create-image.sh b/nixos/maintainers/scripts/oci/create-image.sh
index c01b49e0cce4..0d7332a0b272 100755
--- a/nixos/maintainers/scripts/oci/create-image.sh
+++ b/nixos/maintainers/scripts/oci/create-image.sh
@@ -1,5 +1,7 @@
 #! /usr/bin/env bash
 
+set -euo pipefail
+
 export NIX_PATH=nixpkgs=$(dirname $(readlink -f $0))/../../../..
 export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/oci-image.nix
 
diff --git a/nixos/maintainers/scripts/oci/upload-image.sh b/nixos/maintainers/scripts/oci/upload-image.sh
index ef5413b26ba2..aa187db04564 100755
--- a/nixos/maintainers/scripts/oci/upload-image.sh
+++ b/nixos/maintainers/scripts/oci/upload-image.sh
@@ -1,5 +1,7 @@
 #! /usr/bin/env bash
 
+set -euo pipefail
+
 script_dir="$(dirname $(readlink -f $0))"
 nixpkgs_root="$script_dir/../../../.."
 export NIX_PATH="nixpkgs=$nixpkgs_root"
