From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pjsip: add darwin support
Date: Sun, 19 Mar 2023 19:53:21 +0000
Message-ID: <220884.rc1141458921@nixpkgs.nixlore.dev>
In-Reply-To: <220884.rc1139362305@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev> <220884.rc1139362305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884#discussion_r1141458921
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
> @@ -41,21 +45,28 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  preConfigure = ''
> +    export LD=$CC
> +  '';
> +
> +  configureFlags = [ "--enable-shared" ]
> +    # darwin-ssl is a deprecated SSL library that requires
> +    # a more recent version of Apple SDK 10 which is not in nixpkgs.

Thanks. That was the missing link. Works great! :smile:
