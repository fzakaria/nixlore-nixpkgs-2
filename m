From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: fix a bunch of broken packages
Date: Wed, 03 Jun 2020 08:51:34 +0000
Message-ID: <89376.rc434410634@nixpkgs.nixlore.dev>
In-Reply-To: <89376.patch.0fc103ca7254@nixpkgs.nixlore.dev>
References: <89376@nixpkgs.nixlore.dev> <89376.patch.0fc103ca7254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89376#discussion_r434410634
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
> @@ -20,9 +22,13 @@ buildPythonPackage rec {
> [...]
> -    pytest -k 'not restore_current_app_fallback and not msgpack and not on_apply' \
> +    pytest -k 'not restore_current_app_fallback and not msgpack and not on_apply and not pytest' \
> +      --ignore=t/unit/contrib/test_pytest.py \
>        --ignore=t/unit/concurrency/test_eventlet.py \
> +      --ignore=t/unit/bin/test_multi.py \
> +      --ignore=t/unit/apps/test_multi.py \
>        --ignore=t/unit/backends/test_mongodb.py
>    '';

cannot comment in the meta section below, so adding here.
would it worth adding a `maintainer` for this package?
