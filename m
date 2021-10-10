From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wandb: init at 0.12.7
Date: Sun, 10 Oct 2021 18:11:56 +0000
Message-ID: <138474.rc725676744@nixpkgs.nixlore.dev>
In-Reply-To: <138474.rc722166758@nixpkgs.nixlore.dev>
References: <138474@nixpkgs.nixlore.dev> <138474.rc722166758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138474#discussion_r725676744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # The wandb requirements.txt does not distinguish python2/3 dependencies. We
> +  # need to drop the subprocess32 dependency when building for python3.
> +  patchPhase = lib.optional python.isPy3 ''
> +    sed -i 's/^subprocess32>=.*//' requirements.txt
> +  '';
> +
> +  # git is not a setup.py dependency of wandb, but wandb does expect git to be
> +  # in PATH.

If GitPython exec's git it should not be required explicitly here.
