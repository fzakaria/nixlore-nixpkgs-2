From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.38.3 -> 0.41.1
Date: Fri, 04 Jun 2021 13:58:34 +0000
Message-ID: <125432.rc645592823@nixpkgs.nixlore.dev>
In-Reply-To: <125432.rc645391459@nixpkgs.nixlore.dev>
References: <125432@nixpkgs.nixlore.dev> <125432.rc645391459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125432#discussion_r645592823
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -24,32 +24,31 @@ stdenv.mkDerivation (rec {
>    };
>  
>    ponygbenchmark = fetchurl {

```
these derivations will be built:
  /nix/store/92c72baifbp9s3mmqnbpx2qrpadasgwg-ponyc-0.41.1.drv
building '/nix/store/92c72baifbp9s3mmqnbpx2qrpadasgwg-ponyc-0.41.1.drv'...
unpacking sources
unpacking source archive /nix/store/m13695q8qmhfkhxk901sk5lb9vn6g1nb-source
source root is source
tar (child): /nix/store/irnffa1r8vvvgqp498gz19z1km8vz0gf-source: Cannot read: Is a directory
tar (child): At beginning of tape, quitting now
tar (child): Error is not recoverable: exiting now

gzip: stdin: unexpected end of file
tar: Child returned status 2
tar: Error is not recoverable: exiting now
builder for '/nix/store/92c72baifbp9s3mmqnbpx2qrpadasgwg-ponyc-0.41.1.drv' failed with exit code 2
error: build of '/nix/store/92c72baifbp9s3mmqnbpx2qrpadasgwg-ponyc-0.41.1.drv' failed
```

Well, looks like fetchFromGitHub results in a directory in /nix/store being created instead of a file.  It has to be copied into my build directory... Doing a deep copy of one directory into another doesn't feel right to me.

Is this your intent?
