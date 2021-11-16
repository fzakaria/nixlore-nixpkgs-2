From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] separateDebugInfo: allow any reasonable length of build ID
Date: Tue, 16 Nov 2021 17:02:02 +0000
Message-ID: <146275.patch.dc5e9b2930e2@nixpkgs.nixlore.dev>
In-Reply-To: <146275@nixpkgs.nixlore.dev>
References: <146275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146275/commits/dc5e9b2930e2220128bcc7fdc865df4126b76b8a
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM stdenv produces 16byte build ID, which is different than GCC's
40byte one. They both work well in gdb. Currently we create a directory
layer for first 2byte, so any length greater or equal than 3 should be
fine.
---
 pkgs/build-support/setup-hooks/separate-debug-info.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index 2481d8f50470..36a2f3de40e1 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -20,7 +20,7 @@ _separateDebugInfo() {
 
         # Extract the Build ID. FIXME: there's probably a cleaner way.
         local id="$($READELF -n "$i" | sed 's/.*Build ID: \([0-9a-f]*\).*/\1/; t; d')"
-        if [ "${#id}" != 40 ]; then
+        if [ "${#id}" < 3 ]; then
             echo "could not find build ID of $i, skipping" >&2
             continue
         fi
