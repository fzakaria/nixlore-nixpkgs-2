From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.crc: init at 4.2.0
Date: Thu, 11 May 2023 17:51:58 +0000
Message-ID: <231156.rc1191514334@nixpkgs.nixlore.dev>
In-Reply-To: <231156.rc1191446959@nixpkgs.nixlore.dev>
References: <231156@nixpkgs.nixlore.dev> <231156.rc1191446959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231156#discussion_r1191514334
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crc/default.nix b/pkgs/development/python-modules/crc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "crc" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pytestFlagsArray = [ "test/" "--ignore=test/bench" ];

I would expect that directories work with `disabledTestPaths` as well.

`disabledTests` maps to `-k`
`disabledTestPaths` maps to `--ignore`

It's preferred to use these over cobbling the command line together manually.
