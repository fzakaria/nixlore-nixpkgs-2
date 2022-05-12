From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Thu, 12 May 2022 14:57:03 +0000
Message-ID: <172300.rc871486799@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc871337467@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc871337467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r871486799
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTestPaths = [
> +    # Cyclic dependency: can remove when checkPhase gets a separate derivation
> +    "integrations/test_lightning.py"

🤔 checks out
