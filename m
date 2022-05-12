From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch-lightning: add missing torchmetrics dependency
Date: Thu, 12 May 2022 10:40:07 +0000
Message-ID: <172300.rc871227447@nixpkgs.nixlore.dev>
In-Reply-To: <172300.rc869029553@nixpkgs.nixlore.dev>
References: <172300@nixpkgs.nixlore.dev> <172300.rc869029553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172300#discussion_r871227447
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PyTorchLightning";
> +    repo = "metrics";
> +    rev = "v${version}";
> +    hash = "sha256-AryEhYAeC97dO2pgHoz0Y9F//DVdX6RfCa80gI56iz4=";
> +  };
> +
> +  dontUseSetuptoolsCheck = true;

I can add more `disabledTestPaths` but that'd get ugly. I could move the test suite to `passthru.tests` and leave just imports check.

...would that `pytestCheckHook` had `enabledTests` alternative to `disabledTests`
