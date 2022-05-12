From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Thu, 12 May 2022 17:39:22 +0000
Message-ID: <172300.rc871651072@nixpkgs.nixlore.dev>
In-Reply-To: <172300.patch.291a12d9a77c@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.patch.291a12d9a77c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r871651072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ];
> +
> +  # A cyclic dependency in: integrations/test_lightning.py
> +  doCheck = false;
> +  dontUsePytestCheck = true;
> +  passthru.tests.check = torchmetrics.overridePythonAttrs (a: {
> +    doCheck = true;
> +    dontUsePytestCheck = false;

Isn't ``doCheck = false`` enough? I already applied this technique to multiple packages and needed never to set this.
