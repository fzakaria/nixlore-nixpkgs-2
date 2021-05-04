From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnixxml: fix build, enable tests, fix cross-compile
Date: Tue, 04 May 2021 06:49:52 +0000
Message-ID: <121533.rc625544513@nixpkgs.nixlore.dev>
In-Reply-To: <121533.rc625159092@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev> <121533.rc625159092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533#discussion_r625544513
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
> @@ -11,17 +11,36 @@ stdenv.mkDerivation {
>      sha256 = "sha256-HKQnCkO1TDs1e0MDil0Roq4YRembqRHQvb7lK3GAftQ=";
>    };
>  
> -  preConfigure = ''
> +  postPatch = ''
>      ./bootstrap
> +
> +    # Remove test that fails to prevent test failure.

https://github.com/NixOS/nixpkgs/blob/7cb76200088f45cd24a9aa67fd2f9657943d78a4/pkgs/build-support/setup-hooks/autoreconf.sh#L1-L7

Maybe try this instead:

```nix
  preAutoreconf`= ''
    ./bootstrap
  '';
```
