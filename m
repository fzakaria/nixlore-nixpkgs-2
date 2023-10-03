From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-squashfs.nix: allow disabling compression
Date: Tue, 03 Oct 2023 19:45:25 +0000
Message-ID: <256709.rc1344647056@nixpkgs.nixlore.dev>
In-Reply-To: <256709.rc1334693558@nixpkgs.nixlore.dev>
References: <256709@nixpkgs.nixlore.dev> <256709.rc1334693558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256709#discussion_r1344647056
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

I went ahead and updated it to be `libs.types.nullOr lib.types.string` but I don't really want to do any larger changes right now.  I don't have the stomach for researching every enum value it can take, especially since it seems as you say it can take on arbitrary values depending on the compressor chosen.

Also, this change reminds fairly easy to grok, given that the implementation is in a separate nix file that takes its own parameters, and interpolates them into some bash script. I feel comfortable with this change and it seems like a net improvement. Someone could add more later if they wanted to further customize the squashfs builder.
