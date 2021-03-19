From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Fri, 19 Mar 2021 11:06:07 +0000
Message-ID: <99304.rc597592936@nixpkgs.nixlore.dev>
In-Reply-To: <99304.rc597526975@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.rc597526975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r597592936
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,29 @@
> [...]
> +  nativeBuildInputs = [ go redo-apenwarr ];
>  
> -  preConfigure = ''
> +  buildPhase = ''
>      export GOCACHE=$PWD/.cache
> +    export CFGPATH=/etc/nncp.hjson
> +    export SENDMAIL=sendmail # default value for generated config file
> +    redo ''${enableParallelBuilding:+-j''${NIX_BUILD_CORES}}

done.
