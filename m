From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Sat, 08 Aug 2020 19:42:36 +0000
Message-ID: <92782.rc467497654@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467493809@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r467497654
X-GitHub-Login: leotaku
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

Closure size goes from `148743560` to `149251816`, so it's basically irrelevant. 

I would be very grateful if you could tell me what the policy about adding new configuration options currently is. I generally just see the many e.g. `withCups, withDBengine, withIpmi, withNetfilter, withSsl` configuration options, many of which seem even less relevant than e.g. `withCloud`, and assume that adding new options is good practice. But your comments make me think that they might just be there for backwards compatibility and "no options" is preferred?
