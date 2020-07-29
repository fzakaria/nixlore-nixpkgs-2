From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clipmenu: 6.0.1 -> 6.1.0
Date: Wed, 29 Jul 2020 14:41:39 +0000
Message-ID: <94085.rc462353458@nixpkgs.nixlore.dev>
In-Reply-To: <94085.patch.ce37a2e34913@nixpkgs.nixlore.dev>
References: <94085@nixpkgs.nixlore.dev> <94085.patch.ce37a2e34913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94085#discussion_r462353458
X-GitHub-Login: jb55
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

why was `xsel` and `clipnotify` added to `buildInputs`? I don't think these need to be buildInputs since they are included in the wrapper runtime paths?
