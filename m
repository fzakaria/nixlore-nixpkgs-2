From: "xaverh" <xaverh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clipmenu: 6.0.1 -> 6.1.0
Date: Wed, 29 Jul 2020 15:43:09 +0000
Message-ID: <94085.rc462398950@nixpkgs.nixlore.dev>
In-Reply-To: <94085.rc462353458@nixpkgs.nixlore.dev>
References: <94085@nixpkgs.nixlore.dev> <94085.rc462353458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94085#discussion_r462398950
X-GitHub-Login: xaverh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
> @@ -4,21 +4,22 @@ let
> [...]
> +  postPatch = ''
> +    substituteInPlace ./Makefile --replace /usr "$out"
> +  '';
>  
> -  installPhase = ''
> -    mkdir -p $out/bin
> -    cp clipdel clipmenu clipmenud $out/bin
> +  buildInputs = [ makeWrapper xsel clipnotify ];

The upstream Makefile requires them specifically, although I don't know why.

```make
REQUIRED_BINS := xsel clipnotify
$(foreach bin,$(REQUIRED_BINS),\
    $(if $(shell command -v $(bin) 2> /dev/null),$(info Found `$(bin)`),$(error Missing Dep. Please install `$(bin)`)))
```

https://github.com/cdown/clipmenu/pull/120#issue-387480828
