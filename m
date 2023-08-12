From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.werkzeug: 2.2.3 -> 2.3.6
Date: Sat, 12 Aug 2023 14:48:00 +0000
Message-ID: <245145.rc1292335215@nixpkgs.nixlore.dev>
In-Reply-To: <245145.rc1287808898@nixpkgs.nixlore.dev>
References: <245145@nixpkgs.nixlore.dev> <245145.rc1287808898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245145#discussion_r1292335215
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpbin/default.nix b/pkgs/development/python-modules/httpbin/default.nix
> @@ -62,6 +62,11 @@ buildPythonPackage rec {
>      "test_redirect_to_post"
>      "test_relative_redirect_n_equals_to_1"
>      "test_relative_redirect_n_higher_than_1"
> +    # break with new werkzeug
> +    # disable until PSF fork catches up: https://github.com/psf/httpbin
> +    "test_base64"
> +    "test_digest_auth"
> +    "test_digest_auth_wrong_pass"

Indeed, it worked: https://github.com/NixOS/nixpkgs/compare/77adbeb69e1da83bc8f87e05667345fbbc00aa77..c17fc82201157b2f00e5520052ac8de30062f78c
