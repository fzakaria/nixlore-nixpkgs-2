From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cron-descriptor: 1.2.30 -> 1.2.35
Date: Tue, 02 May 2023 19:10:25 +0000
Message-ID: <229496.rc1182950196@nixpkgs.nixlore.dev>
In-Reply-To: <229496.patch.5ddd329f7cd3@nixpkgs.nixlore.dev>
References: <229496@nixpkgs.nixlore.dev> <229496.patch.5ddd329f7cd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229496#discussion_r1182950196
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -2,25 +2,30 @@
> [...]
>  
>    # remove tests_require, as we don't do linting anyways
>    postPatch = ''
>      sed -i "/'pep8\|flake8\|pep8-naming',/d" setup.py
>    '';
>  
> +  propagatedBuildInputs = [
> +    mock

I believe this should go into `checkInputs` instead of `propagatedBuildInputs`?
