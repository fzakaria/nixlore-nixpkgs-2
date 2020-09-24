From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] st: enable build on darwin
Date: Thu, 24 Sep 2020 22:01:51 +0000
Message-ID: <98668.rc494635510@nixpkgs.nixlore.dev>
In-Reply-To: <98668.rc494634709@nixpkgs.nixlore.dev>
References: <98668@nixpkgs.nixlore.dev> <98668.rc494634709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98668#discussion_r494635510
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/st/default.nix b/pkgs/applications/misc/st/default.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
>    inherit patches;
>  
>    configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
> +  patchPhase = optionalString stdenv.isDarwin ''

Oops, yes
