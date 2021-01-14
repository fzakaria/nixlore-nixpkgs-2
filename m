From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyelftools: unstable-2020-09-23 -> 0.27
Date: Thu, 14 Jan 2021 17:25:04 +0000
Message-ID: <108973.rc557565069@nixpkgs.nixlore.dev>
In-Reply-To: <108973.patch.eeae40f4330a@nixpkgs.nixlore.dev>
References: <108973@nixpkgs.nixlore.dev> <108973.patch.eeae40f4330a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108973#discussion_r557565069
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
> @@ -1,18 +1,18 @@
> [...]
>      repo = pname;
> -    rev = "ab84e68837113b2d700ad379d94c1dd4a73125ea";
> -    sha256 = "sha256-O7l1kj0k8bOSOtZJVzS674oVnM+X3oP00Ybs0qjb64Q=";
> +    rev = "v${version}";
> +    sha256 = "09igdym2qj2fvfcazbz25qybmgz7ccrn25xn3havfkdkka0z0i3p";
>    };
>  
>    doCheck = stdenv.is64bit && !stdenv.isDarwin;

the stdenv is still needed:
```
error: --- UndefinedVarError --------------------------------------------------------------------------------------- nix-env
at: (18:13) in file: /home/jon/.cache/nixpkgs-review/pr-108973/nixpkgs/pkgs/development/python-modules/pyelftools/default.nix

    17|
    18|   doCheck = stdenv.is64bit && !stdenv.isDarwin;
      |             ^
    19|

undefined variable 'stdenv'
```
