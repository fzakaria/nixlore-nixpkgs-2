From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGo{Package,Module}: set trimpath in GOFLAGS
Date: Sun, 15 Nov 2020 03:05:55 +0000
Message-ID: <102986.rc523679365@nixpkgs.nixlore.dev>
In-Reply-To: <102986.rc523642108@nixpkgs.nixlore.dev>
References: <102986@nixpkgs.nixlore.dev> <102986.rc523642108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102986#discussion_r523679365
X-GitHub-Login: Mic92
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

ok.
