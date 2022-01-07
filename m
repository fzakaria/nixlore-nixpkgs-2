From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: Change default arguments
Date: Fri, 07 Jan 2022 12:12:55 +0000
Message-ID: <153782.rc780226705@nixpkgs.nixlore.dev>
In-Reply-To: <153782.patch.aff72617ab1b@nixpkgs.nixlore.dev>
References: <153782@nixpkgs.nixlore.dev> <153782.patch.aff72617ab1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153782#discussion_r780226705
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -33,15 +33,16 @@ let
>      sha256 = pinData.uiSha256;
>    };
>  in
> -mkYarnPackage {
> +mkYarnPackage rec {

Usage of `rec` like this cause people to use attributes as if they're mere let bindings, resulting in unused environment variables in the builder. This makes maintenance harder and causes unnecessary rebuilds sometimes.
