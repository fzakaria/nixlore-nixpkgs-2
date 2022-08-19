From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: don't run vet linter
Date: Fri, 19 Aug 2022 18:20:01 +0000
Message-ID: <187481.rc950458534@nixpkgs.nixlore.dev>
In-Reply-To: <187481.patch.7cf25cb746cd@nixpkgs.nixlore.dev>
References: <187481@nixpkgs.nixlore.dev> <187481.patch.7cf25cb746cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187481#discussion_r950458534
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -276,7 +276,7 @@ let
>        export GOFLAGS=''${GOFLAGS//-trimpath/}
>  
>        for pkg in $(getGoDirs test); do
> -        buildGoDir test "$pkg"
> +        buildGoDir test -vet=off "$pkg"

Not the place to pass flags. `buildGoDir` takes only 2 params, `cmd` and `dir`.

This looks like the place where test flags should be added:

https://github.com/NixOS/nixpkgs/blob/3346909badca499ac5066cef16e5a620101bc339/pkgs/build-support/go/module.nix#L214-L216
