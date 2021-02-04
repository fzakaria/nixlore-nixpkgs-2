From: "colinxs" <colinxs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook fails with libmpi.dbg
Date: Thu, 04 Feb 2021 22:45:41 +0000
Message-ID: <91946.c773652908@nixpkgs.nixlore.dev>
In-Reply-To: <91946@nixpkgs.nixlore.dev>
References: <91946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91946#issuecomment-773652908
X-GitHub-Login: colinxs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For (2), this change was sufficient:
```diff
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -189,6 +189,16 @@ addAutoPatchelfSearchPath() {
             \( -name '*.so' -o -name '*.so.*' \) -print0)
 }

+# TODO need to first check that the DYNAMIC section exists before
+# extracting the size.
+hasEmptyDynamic() {
+    file="$1"
+    hex='0[xX][0-9a-fA-F]\{16\}'
+    line1='DYNAMIC[ \t0-9A-z]*'
+    dynsize="$(readelf -l "$file" | grep "$line1" -A1 | grep -v "$line1" | grep -o "$hex" | head -n 1)"
+    [ "$dynsize" = "0x0000000000000000" ]
+}
+
 autoPatchelf() {
     local norecurse=

@@ -217,6 +227,7 @@ autoPatchelf() {

     while IFS= read -r -d $'\0' file; do
       isELF "$file" || continue
+      hasEmptyDynamic "$file" && continue
       segmentHeaders="$(LANG=C $READELF -l "$file")"
       # Skip if the ELF file doesn't have segment headers (eg. object files).
       # not using grep -q, because it can cause Broken pipe
```

Which just parses the output of `readelf` to get the size of the `DYNAMIC` section. If it's 0/empty, then skip, a) because there's nothing to do, but b) because `patchelf` can't handle empty `DYNAMIC` sections.

I think you could similarly get rid of the "strange: no string table" messages from auto-patchelf.sh and elsewhere from calling  `patchelf` on ELF's with empty `DYNAMIC` sections.

Maybe a cleaner option is for `patchelf` to exit silently without error if the dynamic section is empty (not sure if that's a feature or bug).

Tagging @DavHau since you seem to familiar with this code :).
