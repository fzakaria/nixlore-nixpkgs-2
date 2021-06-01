From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: support meta.broken as a string to explain why it's broken
Date: Tue, 01 Jun 2021 08:49:22 +0000
Message-ID: <109407.rc642908492@nixpkgs.nixlore.dev>
In-Reply-To: <109407.rc637418876@nixpkgs.nixlore.dev>
References: <109407@nixpkgs.nixlore.dev> <109407.rc637418876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109407#discussion_r642908492
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -53,7 +53,7 @@ let
>      hasLicense attrs &&
>      isUnfree (lib.lists.toList attrs.meta.license);
>  
> -  isMarkedBroken = attrs: attrs.meta.broken or false;
> +  isMarkedBroken = attrs: attrs.meta.broken or false != false;

This change would mark all packages without a `meta.broken` attribute as broken.

The original `meta.broken or false != false` is correct, because the `or` is binding stronger than the `!=`.
