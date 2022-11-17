From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwasm: 2.15 -> 2.16
Date: Thu, 17 Nov 2022 02:28:49 +0000
Message-ID: <201335.rc1024693194@nixpkgs.nixlore.dev>
In-Reply-To: <201335.rc1024151305@nixpkgs.nixlore.dev>
References: <201335@nixpkgs.nixlore.dev> <201335.rc1024151305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201335#discussion_r1024693194
X-GitHub-Login: AndersonTorres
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

This is not about overriding per se, but about getting rid of `rec` keyword, as recommended by [Nix Dev Guide](https://nix.dev/) on its [Anti-Patterns](https://nix.dev/anti-patterns/language#rec-expression).
