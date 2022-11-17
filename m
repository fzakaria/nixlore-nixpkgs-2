From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwasm: 2.15 -> 2.16
Date: Thu, 17 Nov 2022 08:48:02 +0000
Message-ID: <201335.rc1024903273@nixpkgs.nixlore.dev>
In-Reply-To: <201335.rc1024151305@nixpkgs.nixlore.dev>
References: <201335@nixpkgs.nixlore.dev> <201335.rc1024151305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201335#discussion_r1024903273
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jwasm/default.nix b/pkgs/development/compilers/jwasm/default.nix
> @@ -3,15 +3,15 @@
> [...]
> +  version = "2.16";
>  
>    src = fetchFromGitHub {
>      owner = "Baron-von-Riedesel";
>      repo  = "JWasm";
> -    rev = "v${version}";
> -    hash = "sha256-ef4uEtEpnqYGhFmxuefJ40zyOuHsiPOLpH/52i7a7KI=";
> +    rev = "v${finalAttrs.version}";

I still fail to understand. It lists two pitfalls. Potential infinite recursion and surprising `overrideAttrs` behavior. Neither of which affects us in a case like this. 

I am asking because I would also do this kind of changes during my contributions, but I fail to see the advantage of it.
