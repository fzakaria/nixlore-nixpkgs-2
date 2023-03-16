From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pjsip: add darwin support
Date: Thu, 16 Mar 2023 21:10:39 +0000
Message-ID: <220884.rc1139362305@nixpkgs.nixlore.dev>
In-Reply-To: <220884.patch.004b7ede99d3@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev> <220884.patch.004b7ede99d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884#discussion_r1139362305
X-GitHub-Login: SuperSandro2000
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

That is wrong, see https://github.com/NixOS/nixpkgs/blob/54b3a83b4483d34daec601256769889bb11e0e81/doc/stdenv/platform-notes.chapter.md?plain=1#L66 how to use the newer sdk
