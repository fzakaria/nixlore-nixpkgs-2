From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.wandb: 0.15.5 -> 0.15.9; remove broken tensorflow from nativeCheckInputs
Date: Fri, 08 Sep 2023 00:10:27 +0000
Message-ID: <252976.rc1319223936@nixpkgs.nixlore.dev>
In-Reply-To: <252976.rc1316423730@nixpkgs.nixlore.dev>
References: <252976@nixpkgs.nixlore.dev> <252976.rc1316423730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252976#discussion_r1319223936
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -73,6 +73,13 @@ buildPythonPackage rec {
>        src = ./hardcode-git-path.patch;
>        git = "${lib.getBin git}/bin/git";
>      })
> +
> +    # Avoid `ImportError: cannot import name 'batched' from 'wandb.util'`

There is no issue but PR.
https://github.com/wandb/wandb/pull/6165

I will remove this patch, as a new version was released yesterday.
