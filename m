From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 5.3.3 -> 6.2.0
Date: Sat, 31 Oct 2020 19:32:49 +0000
Message-ID: <99304.rc515531076@nixpkgs.nixlore.dev>
In-Reply-To: <99304.rc515517881@nixpkgs.nixlore.dev>
References: <99304@nixpkgs.nixlore.dev> <99304.rc515517881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99304#discussion_r515531076
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -9,24 +10,28 @@
> [...]
> -  nativeBuildInputs = [ go ];
> +  nativeBuildInputs = [ go redo-apenwarr ];
>  
> -  preConfigure = ''
> +  buildPhase = ''
>      export GOCACHE=$PWD/.cache
> +    export CFGPATH=/etc/nncp.hjson
> +    export SENDMAIL=/run/wrappers/bin/sendmail

It's only a default value, not a dependency. Do you have a better suggestion? What would be the nix version, without adding a dependency?
