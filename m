From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.werkzeug: 2.2.3 -> 2.3.6
Date: Wed, 09 Aug 2023 00:32:03 +0000
Message-ID: <245145.rc1287808898@nixpkgs.nixlore.dev>
In-Reply-To: <245145.patch.c17fc8220115@nixpkgs.nixlore.dev>
References: <245145@nixpkgs.nixlore.dev> <245145.patch.c17fc8220115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245145#discussion_r1287808898
X-GitHub-Login: tjni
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

Would you mind trying if these two patches fix these test issues?

https://github.com/psf/httpbin/commit/b4e9808a628d1460346ec8790d810586f03bb4ba.patch

https://github.com/psf/httpbin/commit/7facfd8ea1983a4dd8e759d11155e81a682c16a1.patch
