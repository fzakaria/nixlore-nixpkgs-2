From: "ilian" <ilian@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] maintainers/scripts/oci: Fix indentation
Date: Mon, 19 Apr 2021 10:45:56 +0000
Message-ID: <119856.patch.e8fc4d22e9dc@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856/commits/e8fc4d22e9dcf37d5296225d4416945bda5c66e2
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/oci/create-image.sh | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/maintainers/scripts/oci/create-image.sh b/nixos/maintainers/scripts/oci/create-image.sh
index 30583a20a1c6..c01b49e0cce4 100755
--- a/nixos/maintainers/scripts/oci/create-image.sh
+++ b/nixos/maintainers/scripts/oci/create-image.sh
@@ -4,19 +4,19 @@ export NIX_PATH=nixpkgs=$(dirname $(readlink -f $0))/../../../..
 export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/oci-image.nix
 
 if (( $# < 1 )); then
-	(
-	echo "Usage: create-image.sh <architecture>"
-	echo
-	echo "Where <architecture> is one of:"
-	echo "  x86_64-linux"
-	echo "  aarch64-linux"
-	) >&2
+    (
+    echo "Usage: create-image.sh <architecture>"
+    echo
+    echo "Where <architecture> is one of:"
+    echo "  x86_64-linux"
+    echo "  aarch64-linux"
+    ) >&2
 fi
 
 system="$1"; shift
 
 nix-build '<nixpkgs/nixos>' \
-   -A config.system.build.OCIImage \
-   --argstr system "$system" \
-   --option system-features kvm \
-   -o oci-image
+    -A config.system.build.OCIImage \
+    --argstr system "$system" \
+    --option system-features kvm \
+    -o oci-image
