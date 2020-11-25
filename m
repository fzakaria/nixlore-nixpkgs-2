From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Wed, 25 Nov 2020 21:48:04 +0000
Message-ID: <99304.rc530658702@nixpkgs.nixlore.dev>
In-Reply-To: <99304.patch.2b16ff345726@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.patch.2b16ff345726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r530658702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,29 @@
> [...]
> -  nativeBuildInputs = [ go ];
> +  nativeBuildInputs = [ go redo-apenwarr ];
>  
> -  preConfigure = ''
> +  buildPhase = ''
>      export GOCACHE=$PWD/.cache
> +    export CFGPATH=/etc/nncp.hjson
> +    export SENDMAIL=/run/wrappers/bin/sendmail # just a default value for generated config file

This won't work on NixOS and adding defaults which are broken is not great.
