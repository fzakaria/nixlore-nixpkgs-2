From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:42:00 +0000
Message-ID: <228099.rc1364512825@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.9ef74b5fc467@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.9ef74b5fc467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364512825
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontbakery/default.nix b/pkgs/development/python-modules/fontbakery/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +    # Fix tests when not inside a fontbakery git checkout
> +    # https://github.com/googlefonts/fontbakery/pull/4125
> +    ./0002-don-t-assume-the-tests-are-always-running-in-a-git-c.patch
> +    # Mock HTTP requests in tests (note we still have to skip some below)
> +    # https://github.com/googlefonts/fontbakery/pull/4124
> +    ./0003-use-not-listed_on_gfonts_api-condition-instead-of-no.patch
> +    ./0004-use-requests-instead-of-download_file-in-github_gfon.patch
> +    ./0005-mock-HTTP-requests-in-tests.patch

Tests that have open PRs, please use `fetchpatch`. I guess many of these patches are already merged upstream so hopefully this will look different after you'd revisit this PR.
