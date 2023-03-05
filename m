From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appnope: Make available on non-Darwin, styling, update homepage
Date: Sun, 05 Mar 2023 17:22:30 +0000
Message-ID: <208545.rc1125703684@nixpkgs.nixlore.dev>
In-Reply-To: <208545.rc1125702172@nixpkgs.nixlore.dev>
References: <208545@nixpkgs.nixlore.dev> <208545.rc1125702172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208545#discussion_r1125703684
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/appnope/default.nix b/pkgs/development/python-modules/appnope/default.nix
> @@ -1,21 +1,27 @@
> [...]
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
>    meta = {
>      description = "Disable App Nap on macOS";
> -    homepage    = "https://pypi.python.org/pypi/appnope";
> -    platforms   = lib.platforms.darwin;

> The upstream package metadata says otherwise

The upstream code also explicitly handles non-Darwin, and this fallback works fine on Linux: https://github.com/minrk/appnope/blob/38e1e1252c263e4f110b427fd13cb81ac6fe56cb/appnope/__init__.py#L10-L13

:shrug:

> Does corrscope not handle this correct?

Since the package itself doesn't error on Linux in a "not supported here" kind of way, I don't see a clear reason why corrscope should have to care about some metadata detail.

> Also this needs a comment otherwise the next person will put that line right back.

Can do.
