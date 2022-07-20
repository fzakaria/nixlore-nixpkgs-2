From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.hydra: 1.1.1 -> 1.2.0, python310Packages.omegaconf: 2.1.1 -> 2.2.2
Date: Wed, 20 Jul 2022 15:44:41 +0000
Message-ID: <181328.rc925768429@nixpkgs.nixlore.dev>
In-Reply-To: <181328@nixpkgs.nixlore.dev>
References: <181328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181328#discussion_r925768429
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/antlr4_9-python3-runtime/default.nix b/pkgs/development/python-modules/antlr4_9-python3-runtime/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  inherit (antlr4_9.runtime.cpp) version src;
> +  disabled = !isPy3k;
> +
> +  sourceRoot = "source/runtime/Python3";
> +
> +  # in 4.9, test was renamed to tests
> +  checkPhase = ''
> +    cd test*

Since we have a separate expression for 4.8 and 4.9, just `test` would be better here.
