From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] patchShebangs: ignore `-S` after `/usr/bin/env`
Date: Sun, 22 May 2022 13:58:46 +0000
Message-ID: <173995.patch.942d8d31de5a@nixpkgs.nixlore.dev>
In-Reply-To: <173995@nixpkgs.nixlore.dev>
References: <173995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173995/commits/942d8d31de5a93099aa2618a290f1a201f0c1cb2
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it happens quite often that package sources have scripts with shebang like `#!/usr/bin/env -S make -f` or `#!/usr/bin/env -S python3 -B`, where `-S` is meaningless.

`patchShebangs` fails to process that scripts
---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index 04ebcd2cc64e..1fc06a778172 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -62,6 +62,11 @@ patchShebangs() {
         fi
 
         if [[ "$oldPath" == *"/bin/env" ]]; then
+            # ignore -S
+            if [[ $arg0 == "-S" ]]; then
+               read -r oldPath argS arg0 args <<< "${oldInterpreterLine:3}"
+            fi
+
             # Check for unsupported 'env' functionality:
             # - options: something starting with a '-'
             # - environment variables: foo=bar
