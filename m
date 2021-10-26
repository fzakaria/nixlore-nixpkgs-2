From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytm: init at 1.2.0
Date: Tue, 26 Oct 2021 05:32:45 +0000
Message-ID: <142609.rc736165250@nixpkgs.nixlore.dev>
In-Reply-To: <142609.rc736083823@nixpkgs.nixlore.dev>
References: <142609@nixpkgs.nixlore.dev> <142609.rc736083823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142609#discussion_r736165250
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytm/default.nix b/pkgs/development/python-modules/pytm/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, graphviz
> +, pandoc
> +, plantuml
> +}:
> +
> +let
> +  pydal' = pydal.overrideAttrs (old: rec {
> +    version = "20200714.1";

It  is locked through poetry:
https://github.com/izar/pytm/blob/572b16536f6e67c8fe7f09e8d36b1afd12df7771/pyproject.toml#L10
https://github.com/izar/pytm/blob/572b16536f6e67c8fe7f09e8d36b1afd12df7771/poetry.lock#L7
Just unpin pydal and try to build pytm. It will complain that it cannot find a matching version of pydal, because upper and lower bound on the version are set to "20200714.1".
