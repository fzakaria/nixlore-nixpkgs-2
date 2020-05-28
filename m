From: "David Wagner" <wagdav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] create-amis: fix argument check
Date: Thu, 28 May 2020 15:50:39 +0000
Message-ID: <89116.patch.3b1ed035c3e0@nixpkgs.nixlore.dev>
In-Reply-To: <89116@nixpkgs.nixlore.dev>
References: <89116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89116/commits/3b1ed035c3e09c245cbb89449fe3a8ebfdfa61a7
X-GitHub-Login: wagdav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because this script enables `set -u` when no arguments are provided bash
exits with the error:

    $1: unbound variable

instead of the helpful usage message.
---
 nixos/maintainers/scripts/ec2/create-amis.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
index 145eb49ced7a..89e24f2ccfd9 100755
--- a/nixos/maintainers/scripts/ec2/create-amis.sh
+++ b/nixos/maintainers/scripts/ec2/create-amis.sh
@@ -29,7 +29,7 @@ log() {
     echo "$@" >&2
 }
 
-if [ -z "$1" ]; then
+if [ "$#" -ne 1 ]; then
     log "Usage: ./upload-amazon-image.sh IMAGE_OUTPUT"
     exit 1
 fi
