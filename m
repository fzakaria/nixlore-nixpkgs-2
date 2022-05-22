From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] patch-shebangs.sh: ignore fancy shebangs like "#! -*- python -*-"
Date: Sun, 22 May 2022 13:58:47 +0000
Message-ID: <173995.patch.7ea7478396b9@nixpkgs.nixlore.dev>
In-Reply-To: <173995@nixpkgs.nixlore.dev>
References: <173995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173995/commits/7ea7478396b96b20d0fb82265b233372f31121f6
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they end up in `basename: invalid option -- '*'  trying to run `basename -*-`
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 1fc06a778172..24710bf0b340 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -61,6 +61,12 @@ patchShebangs() {
             fi
         fi
 
+        # ignore fancy shebangs like "#! -*- python -*-"
+        if [[ "$oldPath" == "-"* ]]; then
+            echo "$f: ignore unsupported interpreter directive \"$oldInterpreterLine\"" >&2
+            continue
+        fi
+
         if [[ "$oldPath" == *"/bin/env" ]]; then
             # ignore -S
             if [[ $arg0 == "-S" ]]; then
