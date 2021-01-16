From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: add lua support
Date: Sat, 16 Jan 2021 17:06:23 +0000
Message-ID: <109551.rc558965145@nixpkgs.nixlore.dev>
In-Reply-To: <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
References: <109551@nixpkgs.nixlore.dev> <109551.patch.210cea33c8f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109551#discussion_r558965145
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17639,7 +17639,9 @@ in
>  
>    dodgy = with python3Packages; toPythonApplication dodgy;
>  
> -  dovecot = callPackage ../servers/mail/dovecot { };
> +  dovecot = callPackage ../servers/mail/dovecot {
> +    lua = lua5_4;

This is not necessary, but it builds with it and our lua defaults to 5.2 for some reason, which has been EOL since 2015.
