From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGo{Package,Module}: set trimpath in GOFLAGS
Date: Sun, 15 Nov 2020 02:24:45 +0000
Message-ID: <102986.rc523642993@nixpkgs.nixlore.dev>
In-Reply-To: <102986.patch.05a731d614b0@nixpkgs.nixlore.dev>
References: <102986@nixpkgs.nixlore.dev> <102986.patch.05a731d614b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102986#discussion_r523642993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
> @@ -18,6 +18,11 @@ buildGoModule rec {
> [...]
>      "${bash}/bin/bash";
>  
> +  # fix hardcoded GOFLAGS in makefile
> +  postPatch = ''
> +    substituteInPlace GNUmakefile --replace "export GOFLAGS=-mod=vendor" ""
> +  '';
> +
>    # replace the build phase to use the GNUMakefile instead

cc @zimbatm
