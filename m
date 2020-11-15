From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGo{Package,Module}: set trimpath in GOFLAGS
Date: Sun, 15 Nov 2020 02:39:18 +0000
Message-ID: <102986.rc523661174@nixpkgs.nixlore.dev>
In-Reply-To: <102986.rc523642108@nixpkgs.nixlore.dev>
References: <102986@nixpkgs.nixlore.dev> <102986.rc523642108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102986#discussion_r523661174
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -18,6 +18,11 @@ buildGoModule rec {
> [...]
> +  # fix hardcoded GOFLAGS in makefile
> +  postPatch = ''
> +    substituteInPlace GNUmakefile --replace "export GOFLAGS=-mod=vendor" ""
> +  '';
> +
>    # replace the build phase to use the GNUMakefile instead
>    buildPhase = ''
>      make BASH_PATH=$BASH_PATH

This breaks the build, would need to be `GOFLAGS="$GOFLAGS"`.

I'd rather keep the replace as I think it's clearer.
