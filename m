From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 18:54:21 +0000
Message-ID: <92782.rc467493710@nixpkgs.nixlore.dev>
In-Reply-To: <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.patch.edc637fc444e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467493710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -57,18 +60,20 @@ in stdenv.mkDerivation rec {
> [...]
> -    "--localstatedir=/var"
> -    "--sysconfdir=/etc"
> -  ];
> +  configureFlags = [ "--localstatedir=/var" "--sysconfdir=/etc" ]
> +    ++ optional withCloud "--enable-cloud";
>  
>    postFixup = ''
> -    rm -r $out/sbin

Why this unrelated removal?
