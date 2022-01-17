From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Mon, 17 Jan 2022 19:19:57 +0000
Message-ID: <152957.rc786250078@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc777055159@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc777055159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r786250078
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +        "opensfm/test/test_pairs_selection.py"
> +      ];
> +      disabledTests = [
> +        "test_run_all"
> +      ];
> +      outputs = [ "out" "viewer" ];
> +      postInstall = ''
> +        cp --no-preserve=mode -r ./viewer/ $viewer

On the second thought, the derivation's user can always ask for `${opensfm.src}/viewer`, so I'm removing the $viewer output to keep things simple
