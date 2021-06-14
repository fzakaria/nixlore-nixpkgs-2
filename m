From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: refactor writeTextFile to be overridable, fixes #126344
Date: Mon, 14 Jun 2021 15:40:59 +0000
Message-ID: <126758.rc651063153@nixpkgs.nixlore.dev>
In-Reply-To: <126758.r683070056@nixpkgs.nixlore.dev>
References: <126758@nixpkgs.nixlore.dev> <126758.r683070056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126758#discussion_r651063153
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -192,13 +229,25 @@ let
>        fi
>      '';
>  
> +  enabledTest = name: test:
> +    let enabled = if builtins.hasAttr name enabledTests
> +                    then builtins.getAttr name enabledTests
> +                    else false;

```suggestion
    let enabled = enabledTests."${name}" or false;
```
