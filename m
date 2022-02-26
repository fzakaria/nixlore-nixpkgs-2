From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove exception for patchelf#368, as it appears to be fixed (patchelf#380)
Date: Sat, 26 Feb 2022 06:18:20 +0000
Message-ID: <161925.patch.4caa22d17a3a@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925/commits/4caa22d17a3a9f2d788426b912bf2eea06a63387
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh   | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
index e8103078183a..5f6c9fc61df4 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
+++ b/pkgs/stdenv/linux/bootstrap-tools/scripts/unpack-bootstrap-tools.sh
@@ -28,9 +28,7 @@ for i in $($LD_BINARY $out/bin/find $out -type f -executable); do
     interp=$($LD_BINARY ./patchelf --print-interpreter $i 2>/dev/null || echo)
 
     # patchelf --set-interpreter only if a nuke-ref'd interpreter is found
-    if [ -n "${interp}" ] && [ -z "${interp##/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-*/lib*/*}" ] &&
-       # do not --set-interprerter libpthread.so or libc.so due to patchelf bug 368:
-       [ -n "${i##*/lib*/libpthread*.so}" ] && [ -n "${i##*/lib*/libc*.so}" ]; then
+    if [ -n "${interp}" ] && [ -z "${interp##/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-*/lib*/*}" ]; then
       echo patching interpreter of "$i"
       $LD_BINARY ./patchelf --set-interpreter $out/$LD_BINARY "$i"
     fi
