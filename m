From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Fri, 18 Sep 2020 09:53:29 +0000
Message-ID: <98197.rc490835827@nixpkgs.nixlore.dev>
In-Reply-To: <98197.patch.626ce32e9fd5@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev> <98197.patch.626ce32e9fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#discussion_r490835827
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10160,11 +10160,12 @@ in
> [...]
> -      libsForQt5 = pkgs.libsForQt514;
> -    };
> +    pkgs = pkgs.extend (final: prev: {
> +      qt5 = prev.qt514;
> +      libsForQt5 = prev.libsForQt514;
> +    });
>    };
> +

This one's fine. I tested it and it works as expected.
