From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netdata: facilitate building netdata with cloud support
Date: Fri, 26 Feb 2021 16:53:44 +0000
Message-ID: <92782.rc583778061@nixpkgs.nixlore.dev>
In-Reply-To: <92782.rc467493809@nixpkgs.nixlore.dev>
References: <92782@nixpkgs.nixlore.dev> <92782.rc467493809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92782#discussion_r583778061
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

I think `withCloud` could be interesting to some users that would like to ensure that none of their system analytics are streamed to servers owned by the Netdata company. [There seems to be a way](https://github.com/netdata/netdata/issues/9043) to disable the cloud connection at runtime, but it does seem like disabling cloud support at built time is still the only option to ensure no connection is made.

Personally, I think that's useful enough to keep the `withCloud` option, which, in my opinion, also does not add a lot of complexity to the derivation.
