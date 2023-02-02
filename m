From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.timm: init at 0.6.12
Date: Thu, 02 Feb 2023 00:23:47 +0000
Message-ID: <214006.rc1093877875@nixpkgs.nixlore.dev>
In-Reply-To: <214006.patch.6988903887f3@nixpkgs.nixlore.dev>
References: <214006@nixpkgs.nixlore.dev> <214006.patch.6988903887f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214006#discussion_r1093877875
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    torch
> +    torchvision
> +  ];
> +
> +  checkInputs = [ expecttest pytestCheckHook pytest-timeout ];
> +  pytestFlagsArray = [ "tests" ];
> +  # takes too long and tries to download models:
> +  disabledTestPaths = [ "tests/test_models.py" ];

The nix sandbox would block network access, so it's not taking too long, just never.
