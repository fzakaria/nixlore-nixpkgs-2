From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Thu, 31 Mar 2022 13:34:46 +0000
Message-ID: <166537.rc839612689@nixpkgs.nixlore.dev>
In-Reply-To: <166537.rc839335866@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev> <166537.rc839335866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#discussion_r839612689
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

@thiagokokada Aliasing would work.

If we decide to drop the env builds we just remove the `graalvm17-ce-dev` derivation again and add the `aarch64-darwin` platform to `graalvm17-ce`:
```nix
graalvm17-ce = mkGraal rec {
    config = {
      x86_64-darwin = {
        arch = "darwin-amd64";
        products = commonProducts ++ [ "python-installable-svm" ];
      };
      x86_64-linux = {
        arch = "linux-amd64";
        products = commonProducts ++ [ "python-installable-svm" ];
      };
      aarch64-darwin = {
        arch = "darwin-aarch64";
        products = [ "supported products on darwin-aarch64 on release" ];
      };
    };
    version = "22.0.0.2";
    javaVersion = "17";
    platforms = builtins.attrNames config;
  };
```
