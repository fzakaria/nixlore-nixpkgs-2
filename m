From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] maintainers/scripts/oci: add missing parameter
Date: Mon, 19 Apr 2021 10:46:01 +0000
Message-ID: <119856.patch.371cebacb563@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856/commits/371cebacb56399b439185c9461f8494f5f57f77a
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/oci/upload-image.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/maintainers/scripts/oci/upload-image.sh b/nixos/maintainers/scripts/oci/upload-image.sh
index aa187db04564..e4870e94bf54 100755
--- a/nixos/maintainers/scripts/oci/upload-image.sh
+++ b/nixos/maintainers/scripts/oci/upload-image.sh
@@ -18,8 +18,8 @@ EOF
 qcow="oci-image/nixos.qcow2"
 if [ ! -f "$qcow" ]; then
     echo "OCI image $qcow does not exist"
-    echo "Building image with create-image.sh"
-    "$script_dir/create-image.sh"
+    echo "Building image with create-image.sh for 'x86_64-linux'"
+    "$script_dir/create-image.sh" x86_64-linux
     [ -f "$qcow" ] || { echo "Build failed: image not present after build"; exit 1; }
 else
     echo "Using prebuilt image $qcow"
