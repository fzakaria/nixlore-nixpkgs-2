From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 14:17:09 +0000
Message-ID: <166537.rc839662933@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc839335866@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc839335866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r839662933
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

@thiagokokada You are right. We would have to add something like this to `pkgs/top-level/aliases.nix`:
```nix
graalvm17-ce-dev = throw "graalvm17 dev builds were discontinued in ..."
```
This is a bit ugly.

The next graalvm release will be on April 26, 2022: 22.1.0, 21.3.2. Maybe it makes sense 
> to have graalvm17-ce for darwin-aarch64 to map to dev versions temporary.

until then. I'll have a look at it tomorrow.
