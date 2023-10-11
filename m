From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Wire desktop bump
Date: Wed, 11 Oct 2023 16:34:54 +0000
Message-ID: <259996.rc1355353281@nixpkgs.nixlore.dev>
In-Reply-To: <259996.rc1350487406@nixpkgs.nixlore.dev>
References: <259996@nixpkgs.nixlore.dev> <259996.rc1350487406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259996#discussion_r1355353281
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -25,14 +25,20 @@ let
> [...]
> -  version = {
> -    x86_64-darwin = "3.31.4556";
> -    x86_64-linux = "3.31.3060";
> +  version = let
> +    x86_64-darwin = "3.32.4589";
> +  in {
> +    inherit x86_64-darwin;
> +    aarch64-darwin = x86_64-darwin;

IMHO the expression is just a bit confusing, but I also don't care that much.

You're keeping this up to date, and as a maintainer, it's up to you and the other maintainers on how to structure it.
