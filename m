From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Tue, 13 Oct 2020 15:36:00 +0000
Message-ID: <98093.rc504053906@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.f4a58813fa24@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.f4a58813fa24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504053906
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redbaron/default.nix b/pkgs/development/python-modules/redbaron/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ baron ];
> +
> +  checkPhase = ''
> +    rm -rf tests/__pycache__
> +    pytest --ignore=tests/test_bounding_box.py
> +  ''; #error about fixtures
> +
> +  checkInputs = [ pytest ];

I think there's a better way to do that, with `pytestCheckHook` as a start, and `disabledTests`.
