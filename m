From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 14:19:27 +0000
Message-ID: <166537.rc839665470@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc839335866@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc839335866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r839665470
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

It is perfectly ok to alias it to the final derivation:

```nix
graalvm17-ce-dev = graalvm17-ce;
```

Still, I would prefer to avoid creating a new name that we know we will drop later on.
