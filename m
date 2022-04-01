From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.postcss-cli: fix execution of binary
Date: Fri, 01 Apr 2022 16:17:40 +0000
Message-ID: <166804.c1086105442@nixpkgs.nixlore.dev>
In-Reply-To: <166804@nixpkgs.nixlore.dev>
References: <166804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166804#issuecomment-1086105442
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand nodejs packaging well enough to understand why but removing the line with autoprefixer (while not forgetting to remove the trailing backslash in the previous line) and instead adding `ln -s '${self.autoprefixer}/lib/node_modules/autoprefixer' "$out/lib/node_modules/autoprefixer"` doesn't work. Apply the following patch to remove the failing part of the test and try for yourself if you like and test with `nix-build -A nodePackages.postcss-cli.tests`:
```diff
--- a/pkgs/development/node-packages/package-tests/postcss-cli.nix
+++ b/pkgs/development/node-packages/package-tests/postcss-cli.nix
@@ -6,13 +6,6 @@ in
 
 runCommand "${packageName}-tests" { meta.timeout = 60; }
   ''
-    # get version of installed program and compare with package version
-    claimed_version="$(${postcss-cli}/bin/postcss --version)"
-    if [[ "$claimed_version" != "${version}" ]]; then
-      echo "Error: program version does not match package version ($claimed_version != ${version})"
-      exit 1
-    fi
-
     # run basic help command
     ${postcss-cli}/bin/postcss --help > /dev/null
```
