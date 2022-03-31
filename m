From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 08:42:26 +0000
Message-ID: <166537.rc839335866@nixpkgs.nixlore.dev>
In-Reply-To: <166537.patch.2d7d3692c125@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.patch.2d7d3692c125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r839335866
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -20,8 +46,33 @@ in
> [...]
> +    };
>      version = "22.0.0.2";
>      javaVersion = "17";
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +    platforms = builtins.attrNames config;
> +  };
> +
> +  graalvm17-ce-dev = mkGraal rec {

What is the idea when `graalvm17` final is out to `darwin-aarch64`, to alias `graalvm-17-ce-dev = `graalvm17-ce`?

Ideally I would prefer that we don't add a new package and if possible it would be better to have `graalvm17-ce` for  `darwin-aarch64` to map to `dev` versions temporary. But if this is not possible I am fine with the solution above too.
