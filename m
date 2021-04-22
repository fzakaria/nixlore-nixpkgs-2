From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hdate: init 0.10.2
Date: Thu, 22 Apr 2021 18:37:11 +0000
Message-ID: <120250.rc618649344@nixpkgs.nixlore.dev>
In-Reply-To: <120250.rc618643317@nixpkgs.nixlore.dev>
References: <120250@nixpkgs.nixlore.dev> <120250.rc618643317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120250#discussion_r618649344
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdate/default.nix b/pkgs/development/python-modules/hdate/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace "^2020.5" "^2021"

The intention was good but doesn't work well with the versioning schema of `pytz` as far as I can tell. We need something like >=2020.5 that is not limited to <2021.
