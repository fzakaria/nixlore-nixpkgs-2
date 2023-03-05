From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appnope: Make available on non-Darwin, styling, update homepage
Date: Sun, 05 Mar 2023 17:11:01 +0000
Message-ID: <208545.rc1125702172@nixpkgs.nixlore.dev>
In-Reply-To: <208545.patch.38daa6bb44d8@nixpkgs.nixlore.dev>
References: <208545@nixpkgs.nixlore.dev> <208545.patch.38daa6bb44d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208545#discussion_r1125702172
X-GitHub-Login: SuperSandro2000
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

The upstream package metadata says otherwise https://github.com/minrk/appnope/blob/main/setup.py#L51

Does corrscope not handle this correct? Maybe we should upstream a patch to that one package instead.

Also this needs a comment otherwise the next person will put that line right back.

Also the package is missing a mainainter.
