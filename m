From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 18 Nov 2022 11:25:46 +0000
Message-ID: <180732.rc1026328236@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc1026045116@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc1026045116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r1026328236
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,228 @@
> [...]
> +    SDL2
> +    fmt
>    ];
> 
> -  dontUseCmakeConfigure = true;
> +  checkInputs = [
> +    parallel
> +    ruby

Ah, thank you for that catch! I assume the reason it still built with `strictDeps = true` is because `checkInputs` gets added to `nativeBuildInputs` when `doCheck = true`
