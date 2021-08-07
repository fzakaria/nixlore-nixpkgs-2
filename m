From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isso: added generation of javascript files, added module
Date: Sat, 07 Aug 2021 10:20:47 +0000
Message-ID: <132974.rc684615255@nixpkgs.nixlore.dev>
In-Reply-To: <132974.patch.21f0b451550d@nixpkgs.nixlore.dev>
References: <132974@nixpkgs.nixlore.dev> <132974.patch.21f0b451550d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132974#discussion_r684615255
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -25,8 +37,16 @@ with python3Packages; buildPythonApplication rec {
> [...]
> +    nodejs
>    ];
>  
> +  preBuild = ''
> +    ln -s ${nodeDependencies}/lib/node_modules ./node_modules
> +    export PATH="${nodeDependencies}/bin:$PATH"
> +
> +    make js

Should we add -j$NIX_BUILD_CORES?
