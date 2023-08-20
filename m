From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: use makeBinPath instead of patching
Date: Sun, 20 Aug 2023 19:03:17 +0000
Message-ID: <250378.rc1299421971@nixpkgs.nixlore.dev>
In-Reply-To: <250378.rc1299410881@nixpkgs.nixlore.dev>
References: <250378@nixpkgs.nixlore.dev> <250378.rc1299410881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250378#discussion_r1299421971
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -1,17 +1,19 @@
> [...]
>  , python3
> +
>  , ghostscript
> -, coreutils
>  , pdftk
>  , poppler_utils
> +
> +, makeWrapper

I guess it would be faster, but that's not the reason why I always advise people to use it.

The regular `makeWrapper` might cause some issue when running on Darwin, therefore, it's better to take the habit and use `makeBinaryWrapper` instead by default.
