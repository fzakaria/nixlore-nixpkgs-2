From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Wed, 23 Feb 2022 08:50:59 +0000
Message-ID: <161344.rc812668595@nixpkgs.nixlore.dev>
In-Reply-To: <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev> <161344.patch.a13cdfe520d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#discussion_r812668595
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt-exit/default.nix b/pkgs/development/ocaml-modules/lwt-exit/default.nix
> @@ -24,7 +24,8 @@ buildDunePackage rec {
>      ptime
>    ];
>  
> -  doCheck = true;
> +  # for some reason this never exits
> +  doCheck = false;

I'm not sure if this issue is something I introduced or not but it's broken, at least on my machine
