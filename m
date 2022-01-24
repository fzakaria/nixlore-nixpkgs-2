From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] napalm: init at 3.3.1
Date: Mon, 24 Jan 2022 16:20:24 +0000
Message-ID: <156094.rc790910628@nixpkgs.nixlore.dev>
In-Reply-To: <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
References: <156094@nixpkgs.nixlore.dev> <156094.patch.bae61a5785fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156094#discussion_r790910628
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ciscoconfparse/default.nix b/pkgs/development/python-modules/ciscoconfparse/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    poetry-core
> +    black
> +    Fabric
> +    pytest
> +    sphinx
> +  ];
> +
> +  doCheck = false;

Could you add a comment as to why this was done? Also, you should use [`pythonImportsCheck`](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck) when unit tests are disabled, although it can't hurt when they're enabled either.
