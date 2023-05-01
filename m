From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chickenPackages: separate build phases
Date: Mon, 01 May 2023 10:26:32 +0000
Message-ID: <229191.rc1181501956@nixpkgs.nixlore.dev>
In-Reply-To: <229191.rc1181319176@nixpkgs.nixlore.dev>
References: <229191@nixpkgs.nixlore.dev> <229191.rc1181319176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229191#discussion_r1181501956
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/eggDerivation.nix b/pkgs/development/compilers/chicken/5/eggDerivation.nix
> @@ -32,15 +38,14 @@ in
>      for f in $out/bin/*
>      do
>        wrapProgram $f \
> -        --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}" \
> -        --suffix CHICKEN_INCLUDE_PATH : "$out/share" \
> +        --prefix CHICKEN_REPOSITORY_PATH : "$out/lib/chicken/${toString chicken.binaryVersion}:$CHICKEN_REPOSITORY_PATH" \

I am just reverting what I did a few PRs back. I dont know why this broke and I have to investigate that, but for now this repairs some programs that come with some eggs.
