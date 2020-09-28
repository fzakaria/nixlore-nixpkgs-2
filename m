From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libvirt: 6.3.0 -> 6.6.0
Date: Mon, 28 Sep 2020 22:23:17 +0000
Message-ID: <99043.rc496269021@nixpkgs.nixlore.dev>
In-Reply-To: <99043.patch.af8409fc0a7b@nixpkgs.nixlore.dev>
References: <99043@nixpkgs.nixlore.dev> <99043.patch.af8409fc0a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99043#discussion_r496269021
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -17,34 +17,38 @@ let
> [...]
> +    autoreconfHook
> +  ] ++ optional (!stdenv.isDarwin) [
> +    rpcsvc-proto
> +  ] ++ optionals stdenv.isDarwin [
> +    darwin.developer_cmds # needed for rpcgen
>    ];
>  
> -  nativeBuildInputs = [ makeWrapper pkgconfig docutils rpcsvc-proto ]

Note to reviewers: I made including `rpcsvc-proto` conditional on `!isDarwin` since it's not needed on that platform.
