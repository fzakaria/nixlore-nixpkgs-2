From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: broken = stdenv.isDarwin -> stdenv.isDarwin && stdenv.isx86_64
Date: Wed, 01 Jun 2022 20:53:16 +0000
Message-ID: <175653.rc887290603@nixpkgs.nixlore.dev>
In-Reply-To: <175653.rc886309729@nixpkgs.nixlore.dev>
References: <175653@nixpkgs.nixlore.dev> <175653.rc886309729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175653#discussion_r887290603
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/default.nix b/pkgs/applications/misc/hugo/default.nix
> @@ -33,7 +33,7 @@ buildGoModule rec {
>    '';
>  
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

I like the approach of checking the SDK version instead of the architecture if that's the source of the problem — it makes it clearer why it's broken, and makes it more likely it'll be re-evaluated once the SDK it's bumped.  (It's easy to notice a package isn't marked broken but should be, but more difficult to notice a package incorrectly marked broken.)

But using `lib.versionOlder` would be cleaner than `builtins.compareVersion`.
