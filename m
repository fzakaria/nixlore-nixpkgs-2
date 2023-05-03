From: "Luabee" <rynn@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] use getAllOutputNames
Date: Wed, 03 May 2023 22:00:10 +0000
Message-ID: <229758.patch.cdc9d6b56c74@nixpkgs.nixlore.dev>
In-Reply-To: <229758@nixpkgs.nixlore.dev>
References: <229758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229758/commits/cdc9d6b56c7446a10ad2427ccccd08c2e8c94f19
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index cf7b8b0a9536..1db12abc9b38 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -195,7 +195,7 @@ _multioutStatics() {
     if [ $acount != 0 ]; then
         # Some of *.a files are linker scripts where moving broke the paths.
         local output
-        for output in $outputs; do
+        for output in $(getAllOutputNames); do
             if [ "${!output}" = "${!outputStatic}" ]; then continue; fi
             sed "/^GROUP/s|${!output}/lib/lib|${!outputStatic}/lib/lib|g" \
               -i $as
