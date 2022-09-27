From: "intelfx" <intelfx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-system-tarball: use `pixz -t`
Date: Tue, 27 Sep 2022 10:51:35 +0000
Message-ID: <187817.rc981083163@nixpkgs.nixlore.dev>
In-Reply-To: <187817.rc980500852@nixpkgs.nixlore.dev>
References: <187817@nixpkgs.nixlore.dev> <187817.rc980500852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187817#discussion_r981083163
X-GitHub-Login: intelfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-system-tarball.nix b/nixos/lib/make-system-tarball.nix
> @@ -22,7 +22,7 @@
>    # Extra tar arguments
>  , extraArgs ? ""
>    # Command used for compression
> -, compressCommand ? "pixz"
> +, compressCommand ? "pixz -t"

Interesting, I was not aware of multiprocessor support in xz (`xz -T`), but from cursory testing it would seem that pixz is slightly wall-clock faster (i. e. uses cores more efficiently), especially on high compression settings.

That said, I can change it to use `xz -T` if you suggest that.
