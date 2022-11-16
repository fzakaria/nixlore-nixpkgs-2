From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jwasm: 2.15 -> 2.16
Date: Wed, 16 Nov 2022 15:23:10 +0000
Message-ID: <201335.rc1024151305@nixpkgs.nixlore.dev>
In-Reply-To: <201335.patch.c371787587da@nixpkgs.nixlore.dev>
References: <201335@nixpkgs.nixlore.dev> <201335.patch.c371787587da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201335#discussion_r1024151305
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

May I ask, what is the point of allowing to override the rev here? I understand that `finalAttrs` allows for finer overriding of the attributes, but if I specify another rev, then it would fetch a different git commit, which would result in a different sha256 sum anyway.
