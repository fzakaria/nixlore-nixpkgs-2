From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] maintainers/scripts/oci: Allow A1 image builds
Date: Mon, 19 Apr 2021 10:45:51 +0000
Message-ID: <119856.patch.5056824e64bb@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856/commits/5056824e64bb3ea15a97ec91b3abe2331d403184
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/oci/create-image.sh | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/oci/create-image.sh b/nixos/maintainers/scripts/oci/create-image.sh
index f876872289cd..30583a20a1c6 100755
--- a/nixos/maintainers/scripts/oci/create-image.sh
+++ b/nixos/maintainers/scripts/oci/create-image.sh
@@ -3,8 +3,20 @@
 export NIX_PATH=nixpkgs=$(dirname $(readlink -f $0))/../../../..
 export NIXOS_CONFIG=$(dirname $(readlink -f $0))/../../../modules/virtualisation/oci-image.nix
 
+if (( $# < 1 )); then
+	(
+	echo "Usage: create-image.sh <architecture>"
+	echo
+	echo "Where <architecture> is one of:"
+	echo "  x86_64-linux"
+	echo "  aarch64-linux"
+	) >&2
+fi
+
+system="$1"; shift
+
 nix-build '<nixpkgs/nixos>' \
    -A config.system.build.OCIImage \
-   --argstr system x86_64-linux \
+   --argstr system "$system" \
    --option system-features kvm \
    -o oci-image
