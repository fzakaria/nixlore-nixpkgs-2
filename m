From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.type-infer: init at 0.0.15
Date: Tue, 19 Sep 2023 18:51:54 +0000
Message-ID: <256148.rc1330568837@nixpkgs.nixlore.dev>
In-Reply-To: <256148.patch.ef0af5b000ab@nixpkgs.nixlore.dev>
References: <256148@nixpkgs.nixlore.dev> <256148.patch.ef0af5b000ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256148#discussion_r1330568837
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/type-infer/default.nix b/pkgs/development/python-modules/type-infer/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  buildEnv = with lib; [
> +    "NLTK_DATA=${testNltkData}"
> +  ];
> +
> +  # pythonImportsCheck is not used as the package requires NLTK_DATA to be be set, or it starts downloading data
> +  # There is no way to set environment variables for pythonImportsCheck
> +  # without tests I want to at least check that the package can be imported

what happens if you set `env.NLTK_DATA` for the entire derivation, does it still fail ?
