From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: refactor
Date: Fri, 30 Dec 2022 21:12:00 +0000
Message-ID: <208384.rc1059520945@nixpkgs.nixlore.dev>
In-Reply-To: <208384.patch.c558d50b4566@nixpkgs.nixlore.dev>
References: <208384@nixpkgs.nixlore.dev> <208384.patch.c558d50b4566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208384#discussion_r1059520945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -26,23 +26,27 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      meson
>      ninja
> -  ];
> +  ] ++ (with python3.pkgs; [
> +    wrapPython
> +  ]);

```suggestion
    python3.pkgs.wrapPython
  ];
```
