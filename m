From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: don't run vet linter
Date: Fri, 19 Aug 2022 18:20:35 +0000
Message-ID: <187481.rc950458887@nixpkgs.nixlore.dev>
In-Reply-To: <187481.patch.7cf25cb746cd@nixpkgs.nixlore.dev>
References: <187481@nixpkgs.nixlore.dev> <187481.patch.7cf25cb746cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187481#discussion_r950458887
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/package.nix b/pkgs/build-support/go/package.nix
> @@ -237,7 +237,7 @@ let
>        export GOFLAGS=''${GOFLAGS//-trimpath/}
>  
>        for pkg in $(getGoDirs test); do
> -        buildGoDir test "$pkg"
> +        buildGoDir test -vet=off "$pkg"

Same as previous comment.
