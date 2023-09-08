From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wandb: 0.15.5 -> 0.15.9; remove broken tensorflow from nativeCheckInputs
Date: Fri, 08 Sep 2023 00:12:37 +0000
Message-ID: <252976.rc1319225175@nixpkgs.nixlore.dev>
In-Reply-To: <252976.rc1316425834@nixpkgs.nixlore.dev>
References: <252976@nixpkgs.nixlore.dev> <252976.rc1316425834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252976#discussion_r1319225175
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -137,6 +143,8 @@ buildPythonPackage rec {
>    preCheck = ''
>      export HOME=$(mktemp -d)
>      export BOKEH_CDN_VERSION=${bokeh.version}
> +    # Prevent conflict with unittest conftest

> please avoid including comments in shell strings. they unnecessarily impact drv hashes

sure.

> also do we have a github issue for this one? why is there a conflict? why can't we just disable that test?

It could be controlled by pytest flags.
