From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Wed, 21 Apr 2021 01:02:40 +0000
Message-ID: <119986.rc617131286@nixpkgs.nixlore.dev>
In-Reply-To: <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r617131286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -90,16 +109,42 @@ stdenv.mkDerivation rec {
>        "-DKICAD_STDLIB_DEBUG=ON"
>        "-DKICAD_USE_VALGRIND=ON"
>      ]
> +    ++ optionals (sanitize) [
> +      "-DKICAD_SANITIZE=ON"
> +    ]
> +    ++ optionals (withWayland) [

```suggestion
    ] ++ optionals sanitize [
      "-DKICAD_SANITIZE=ON"
    ] ++ optionals withWayland [
```
