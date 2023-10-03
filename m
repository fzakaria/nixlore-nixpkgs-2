From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Tue, 03 Oct 2023 19:46:19 +0000
Message-ID: <256709.rc1344647958@nixpkgs.nixlore.dev>
In-Reply-To: <256709.rc1334693558@nixpkgs.nixlore.dev>
References: <256709@nixpkgs.nixlore.dev> <256709.rc1334693558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256709#discussion_r1344647958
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

(Hope it's okay, I'm going to mark this as resolved, I did at least get rid of the stringy-"none" business. And I re-tested this change with `isoImage.compression = null` and testing it with my flake script that builds the ISO and tests it.)
