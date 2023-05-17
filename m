From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.21.4
Date: Wed, 17 May 2023 15:15:18 +0000
Message-ID: <230566.rc1196687773@nixpkgs.nixlore.dev>
In-Reply-To: <230566.rc1187487410@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev> <230566.rc1187487410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566#discussion_r1196687773
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonRelaxDeps = true;
> +
> +  propagatedBuildInputs = [ regex ];
> +
> +  pythonImportsCheck = [ "oelint_parser" ];
> +
> +  # Currently fails due to various issues
> +  doCheck = false;

I tried that, but did not realize I that `pytestCheckHook` must come _after_ all other `pytest`-dependencies in `checkInputs`, which otherwise result in some transient dependencies. Not exactly obvious 😓.
