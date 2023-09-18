From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dtw-python: init at 1.3.0
Date: Mon, 18 Sep 2023 03:10:21 +0000
Message-ID: <255501.rc1328213145@nixpkgs.nixlore.dev>
In-Reply-To: <255501.patch.163ae47dcce7@nixpkgs.nixlore.dev>
References: <255501@nixpkgs.nixlore.dev> <255501.patch.163ae47dcce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255501#discussion_r1328213145
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dtw-python/default.nix b/pkgs/development/python-modules/dtw-python/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    numpy
> +  ];
> +
> +  # We need to run tests after installation, because tests expect package to be installed and have all c files compiled
> +  nativeCheckInputs = [ pytest ];
> +  postInstall = ''
> +    pytest
> +  '';

I think this problem is related to #255262.
Can we use pytestCheckHook with
```
preCheck = ''
  cd $out
''
```
here?
