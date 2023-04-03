From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Mon, 03 Apr 2023 12:12:28 +0000
Message-ID: <211829.rc1155877561@nixpkgs.nixlore.dev>
In-Reply-To: <211829.rc1132898549@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev> <211829.rc1132898549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#discussion_r1155877561
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/solidpython/default.nix b/pkgs/development/python-modules/solidpython/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "poetry.masonry.api" "poetry.core.masonry.api"
> +  '';
> +
> +  pythonImportsCheck = [ "solid" ];
> +

Good catch, I added `unittestCheckHook` (and a minor patch) in order to run those tests
