From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.energyflow: init at 1.3.2
Date: Mon, 26 Sep 2022 14:55:46 +0000
Message-ID: <192781.rc980139338@nixpkgs.nixlore.dev>
In-Reply-To: <192781.patch.4d213f68566c@nixpkgs.nixlore.dev>
References: <192781@nixpkgs.nixlore.dev> <192781.patch.4d213f68566c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192781#discussion_r980139338
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +  pytestFlagsArray = [
> +    "energyflow/tests"
> +  ];
> +  preCheck = ''
> +    rm energyflow/tests/test_archs.py # requires tensorflow
> +    rm energyflow/tests/test_emd.py # requires "ot"
> +  '';

We do have tensorflow, but I assume you don't want to create a dependency onto that?

```suggestion
  disabledTestPaths = ['
    "energyflow/tests/test_archs.py" # requires tensorflow
    "energyflow/tests/test_emd.py" # requires "ot
  ];
```
