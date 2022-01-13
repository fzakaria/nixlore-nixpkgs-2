From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Thu, 13 Jan 2022 13:05:07 +0000
Message-ID: <153896.rc783938401@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.d2b979b35497@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.d2b979b35497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r783938401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/boxx/default.nix b/pkgs/development/python-modules/boxx/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  checkInputs = [
> +    xvfb-run
> +    pytorch
> +    torchvision
> +  ];
> +
> +  checkPhase = ''
> +    xvfb-run python -m unittest

I am not sure if we want to use ``${python.interpreter}`` here, too. If it does not work on the first or second try, we can ignore it.
