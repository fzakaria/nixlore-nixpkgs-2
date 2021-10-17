From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sun, 17 Oct 2021 23:47:07 +0000
Message-ID: <136233.rc730497504@nixpkgs.nixlore.dev>
In-Reply-To: <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev> <136233.patch.1f934dad304e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#discussion_r730497504
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/owncast.nix b/nixos/tests/owncast.nix
> @@ -0,0 +1,21 @@
> +{ system ? builtins.currentSystem, config ? { }
> +, pkgs ? import ../.. { inherit system config; } }:
> +
> +with import (nixpkgs + "/nixos/lib/testing-python.nix") { inherit system; };

This test doesn't even eval, because "nixpkgs" is undefined here.
