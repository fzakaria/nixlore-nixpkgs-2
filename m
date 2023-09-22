From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Fri, 22 Sep 2023 18:30:55 +0000
Message-ID: <256709.rc1334705812@nixpkgs.nixlore.dev>
In-Reply-To: <256709.rc1334693558@nixpkgs.nixlore.dev>
References: <256709@nixpkgs.nixlore.dev> <256709.rc1334693558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256709#discussion_r1334705812
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-squashfs.nix b/nixos/lib/make-squashfs.nix
> @@ -8,6 +8,9 @@
>    comp ? "xz -Xdict-size 100%"
>  }:
>  
> +let
> +  compFlag = if comp == "none" then "-no-compression" else "-comp ${comp}";

Ah. At first I was going to protest since I'd still have to have a conditional for the flags, but I do see your point about composing the list of extra args as being more elegant/correct.

I guess my only concern is breaking other uses, but maybe that can be resolved.
