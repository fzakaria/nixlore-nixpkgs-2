From: "shihanng" <shihanng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: 2023.03.21 -> 2023.06.15
Date: Thu, 13 Jul 2023 13:27:45 +0000
Message-ID: <243273.rc1262561295@nixpkgs.nixlore.dev>
In-Reply-To: <243273.patch.e27415632b4e@nixpkgs.nixlore.dev>
References: <243273@nixpkgs.nixlore.dev> <243273.patch.e27415632b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243273#discussion_r1262561295
X-GitHub-Login: shihanng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -112,7 +112,7 @@ let
>        dontBuild = true; # we've already built
>  
>        doCheck = true;
> -      nativeCheckInputs = [ bash fish zsh ] ++ (lib.optionals stdenv.isDarwin [ getconf ]);
> +      nativeCheckInputs = [ bat bash fish zsh ] ++ (lib.optionals stdenv.isDarwin [ getconf ]);

When I was testing the new config in my local environment:

```
nix-build -A bat-extras ~/dev/me/github.com/nixos/nixpkgs
```

I get the `bat was not found on $PATH` error in the tests in L118. Adding `bat` here resolves the issue.
