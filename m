From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Mon, 29 Nov 2021 02:24:39 +0000
Message-ID: <146430.rc757999843@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc756474338@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc756474338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r757999843
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-runner

Is it much worse to just include `pytest-runner` in the input checks, even if it's useless? At least the package script looks cleaner without `postPatch`.
