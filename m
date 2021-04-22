From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Thu, 22 Apr 2021 17:57:15 +0000
Message-ID: <92782.rc618623658@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467493809@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r618623658
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -57,18 +60,20 @@ in stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  configureFlags = [
> -    "--localstatedir=/var"
> -    "--sysconfdir=/etc"
> -  ];
> +  configureFlags = [ "--localstatedir=/var" "--sysconfdir=/etc" ]
> +    ++ optional withCloud "--enable-cloud";

Looks like the cloud disabling is now fixed upstream?

Given that, I propose the package just gets built with cloud support.
