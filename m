From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: separateDebugInfo causes impurity (ca-derivations)
Date: Tue, 13 Sep 2022 21:57:05 +0000
Message-ID: <151475.c1245992562@nixpkgs.nixlore.dev>
In-Reply-To: <151475@nixpkgs.nixlore.dev>
References: <151475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151475#issuecomment-1245992562
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following hack makes it slightly better (outputs are now almost identical), but Build ID still is not stable (presumably because it gets calculated before $out is overwritten with CA store path).

The hack:

```diff
--- a/pkgs/build-support/setup-hooks/reproducible-builds.sh
+++ b/pkgs/build-support/setup-hooks/reproducible-builds.sh
@@ -5,6 +5,7 @@
 NIX_CFLAGS_COMPILE="${NIX_CFLAGS_COMPILE:-} -frandom-seed=$(
     outbase="${out##*/}"
     randomseed="${outbase:0:10}"
+    randomseed=not-random-at-all
     echo $randomseed
 )"
 export NIX_CFLAGS_COMPILE
```
