From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Fri, 01 Apr 2022 12:33:08 +0000
Message-ID: <166537.rc840540968@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc839335866@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc839335866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r840540968
X-GitHub-Login: tricktron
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

Ok, so I changed it so that `graalvmXX-ce` uses the dev versions on `aarch64-darwin` only and removed the `graalvmXX-ce-dev` again.
