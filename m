From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Tue, 10 May 2022 22:22:53 +0000
Message-ID: <172395.rc869723600@nixpkgs.nixlore.dev>
In-Reply-To: <172395.patch.34ca5d865163@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.patch.34ca5d865163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r869723600
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/autoconf-cache/default.nix b/pkgs/build-support/autoconf-cache/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  src = ./src;
> +
> +  buildInputs = [ gettext autoconf automake ];
> +  buildPhase = ''
> +    autoreconf --install --force
> +    echo 'declare -p > seed.1' >> configure
> +    ./configure
> +    grep -E -- '-- (ac|am|gl)_cv_' < seed.1 | sed 's/declare --/export/' > seed.2

i see the bash configure script has a `cache_file=/dev/null`
and the --config-cache option sets that 
```
  --config-cache | -C)
    cache_file=config.cache ;;
```
 so that could be set to a file containing those so no getenv needed
 
 
 ```
   -cache-file | --cache-file | --cache-fil | --cache-fi \
  | --cache-f | --cache- | --cache | --cach | --cac | --ca | --c)
    ac_prev=cache_file ;;
  -cache-file=* | --cache-file=* | --cache-fil=* | --cache-fi=* \
  | --cache-f=* | --cache-=* | --cache=* | --cach=* | --cac=* | --ca=* | --c=*)
    cache_file=$ac_optarg ;;
```
