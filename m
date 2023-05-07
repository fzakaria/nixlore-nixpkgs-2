From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jinja2: build offline documentation in separate derivation
Date: Sun, 07 May 2023 15:06:45 +0000
Message-ID: <229569.rc1186869196@nixpkgs.nixlore.dev>
In-Reply-To: <229569.rc1186786531@nixpkgs.nixlore.dev>
References: <229569@nixpkgs.nixlore.dev> <229569.rc1186786531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229569#discussion_r1186869196
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
> @@ -10,60 +11,77 @@
> [...]
> +
> +    pytestFlagsArray = [
> +      # Avoid failure due to deprecation warning
> +      # Fixed in https://github.com/python/cpython/pull/28153
> +      # Remove after cpython 3.9.8
> +      "-p no:warnings"
> +    ];
> +

Updated to use passthru and make patch smaller. Is there functional difference between `passthru` and `//`, or it is just matter of code style?
