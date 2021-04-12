From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Buck versions don't match
Date: Mon, 12 Apr 2021 13:03:11 +0000
Message-ID: <119224.c817792742@nixpkgs.nixlore.dev>
In-Reply-To: <119224@nixpkgs.nixlore.dev>
References: <119224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119224#issuecomment-817792742
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did try to investigate by bumping buck to its latest release that should be Python3 compatible but didn't get very far as I am unfamiliar with the build system. But maybe the patch helps

```
diff --git a/pkgs/development/tools/build-managers/buck/default.nix b/pkgs/development/tools/build-managers/buck/default.nix
index 41fc0940b9d..72fdab0cab9 100644
--- a/pkgs/development/tools/build-managers/buck/default.nix
+++ b/pkgs/development/tools/build-managers/buck/default.nix
@@ -1,14 +1,14 @@
-{ stdenv, fetchFromGitHub, jdk, ant, python2, python2Packages, watchman, bash, makeWrapper }:
+{ stdenv, fetchFromGitHub, jdk, ant, python3, python3Packages, watchman, bash, makeWrapper }:

 stdenv.mkDerivation rec {
   pname = "buck";
-  version = "2019.10.17.01";
+  version = "2021.01.12.01";

   src = fetchFromGitHub {
     owner = "facebook";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1irgp8yq1z11bq3b83yxvj35wqqq7y7b8q4d4y0hc05ac19ja0vj";
+    sha256 = "16jkl6731qll9fy6zr4f9dbyg1376d1psr5rs1sp9xq6wx1qqn1l";
   };

   patches = [ ./pex-mtime.patch ];
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     grep -l -r '/bin/bash' --null | xargs -0 sed -i -e "s!/bin/bash!${bash}/bin/bash!g"
   '';

-  buildInputs = [ jdk ant python2 watchman python2Packages.pywatchman ];
+  buildInputs = [ jdk ant python3 watchman python3Packages.pywatchman];
   nativeBuildInputs = [ makeWrapper ];

   buildPhase = ''
```

With this I encountered a failure at the end of the build

```
BUILT 1857/1861 JOBS 11.8s //src/com/facebook/buck/cli:main
BUILT 1858/1861 JOBS 0.3s //programs:calculate-buck-binary-hash
BUILT 1859/1861 JOBS 0.0s //programs:bucklib
BUILT 1860/1861 JOBS 10.6s //src/com/facebook/buck/cli:main-fixed
BUILT 1861/1861 JOBS 5.6s //programs:buck
DOWNLOADED 0 ARTIFACTS, 0.00 BYTES, 100.0% CACHE MISS
BUILDING: FINISHED IN 2m 0.8s (100%) 1861/1861 JOBS, 1861 UPDATED
BUILD SUCCEEDED
installing
install: cannot stat 'buck-out/gen/programs/buck.pex': No such file or directory
builder for '/nix/store/w7jw4hcj6vcqlk57sd4g56g1adk2mzfa-buck-2021.01.12.01.drv' failed with exit code 1
```
