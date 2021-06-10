From: "haskie-lambda" <haskie-lambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 10 Jun 2021 07:23:57 +0000
Message-ID: <125350.rc648918384@nixpkgs.nixlore.dev>
In-Reply-To: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r648918384
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -57,23 +64,28 @@ stdenv.mkDerivation rec {
>    src = srcFolder;
>  
>    dontBuild = true;
> +  #phases = [unpackPhase installPhase installCheckPhase];
> +  unpackPhase = ''

@roberth I am still having problems with the unpack phase even if I use dont build:
```
-build --option build-use-sandbox true -A typedb
these derivations will be built:
  /nix/store/srgpxriy2k5ysd4f509k0wrcbhvl2cgd-typedb-2.1.1.drv
building '/nix/store/srgpxriy2k5ysd4f509k0wrcbhvl2cgd-typedb-2.1.1.drv'...
unpacking sources
here
env-vars
here2
tar: typedb-all-linux-2.1.1.tar.gz: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
builder for '/nix/store/srgpxriy2k5ysd4f509k0wrcbhvl2cgd-typedb-2.1.1.drv' failed with exit code 2
error: build of '/nix/store/srgpxriy2k5ysd4f509k0wrcbhvl2cgd-typedb-2.1.1.drv' failed
```
the archive is not in scope yet again;
is this still connected to the phases or is it something different?
