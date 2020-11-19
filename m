From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openafs 1.9 init and 1.6 deprecation
Date: Thu, 19 Nov 2020 09:51:15 +0000
Message-ID: <104105.rc526728253@nixpkgs.nixlore.dev>
In-Reply-To: <104105.patch.1e97f1d45528@nixpkgs.nixlore.dev>
References: <104105@nixpkgs.nixlore.dev> <104105.patch.1e97f1d45528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104105#discussion_r526728253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.9/module.nix b/pkgs/servers/openafs/1.9/module.nix
> @@ -11,33 +13,20 @@ in stdenv.mkDerivation {
> [...]
> -  ];
> -  nativeBuildInputs = [ autoconf automake flex perl bison which ] ++ kernel.moduleBuildDependencies;
> +  nativeBuildInputs = [ autoconf automake flex libtool_2 perl which yacc ]
> +    ++ kernel.moduleBuildDependencies;
> +
> +  buildInputs = [ kerberos ];
> +
> +  patches = [];

Do you want to leave this in place for easier overriding?
