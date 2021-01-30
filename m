From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: warn about use of inherited lib
Date: Sat, 30 Jan 2021 11:07:18 +0000
Message-ID: <111284.rc567232257@nixpkgs.nixlore.dev>
In-Reply-To: <111284.patch.227693ed69a0@nixpkgs.nixlore.dev>
References: <111284@nixpkgs.nixlore.dev> <111284.patch.227693ed69a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111284#discussion_r567232257
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -152,10 +152,6 @@ let
>          inherit lib config stdenv;
>        }) mkDerivation;
>  
> -      # For convenience, bring in the library functions in lib/ so
> -      # packages don't have to do that themselves.
> -      inherit lib;
> -

external expressions galore will probably break by doing this. It will surely need a release note.
It would also be nice if we could have some sort of message to the user about it's removal, maybe a `throw`?
