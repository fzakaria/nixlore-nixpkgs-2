From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Replace make-etc.sh with nix and bash
Date: Thu, 22 Jul 2021 15:56:09 +0000
Message-ID: <131102.rc674943135@nixpkgs.nixlore.dev>
In-Reply-To: <131102.rc674937610@nixpkgs.nixlore.dev>
References: <131102@nixpkgs.nixlore.dev> <131102.rc674937610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131102#discussion_r674943135
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -8,21 +8,43 @@ let
> [...]
> -
> -    builder = ./make-etc.sh;
> -
> +  etcEntryBuilder = { target, source, mode, user, group, ... }:
> +    if hasInfix "*" source then
> +      # If the source name contains '*', perform globbing.
> +      /* sh */ ''
> +        mkdir -p "$out/etc/${target}"

Why not? I really don't want `target` to be globbed. It's `source` that's supposed to be globbed.
