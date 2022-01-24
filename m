From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 14:39:20 +0000
Message-ID: <156347.rc790806902@nixpkgs.nixlore.dev>
In-Reply-To: <156347.rc790747786@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.rc790747786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790806902
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "mkdocs/tests/*.py" ];
> +
> +  disabledTests = [
> +    # Don't start a test server
> +    "testing_server"

The upstream uses `python -m unittest discover`, though I could reproduce that missing fixture with unittest as well iirc.
