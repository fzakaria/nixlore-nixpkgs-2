From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shen-sbcl: rewrite
Date: Wed, 08 Sep 2021 04:47:32 +0000
Message-ID: <136660.rc704035364@nixpkgs.nixlore.dev>
In-Reply-To: <136660.rc702321065@nixpkgs.nixlore.dev>
References: <136660@nixpkgs.nixlore.dev> <136660.rc702321065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136660#discussion_r704035364
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/shen-sbcl/default.nix b/pkgs/development/interpreters/shen-sbcl/default.nix
> @@ -1,30 +1,39 @@
> [...]
> -    make sbcl
>    '';
> +
> +  buildFlags = [ "build-sbcl" ];
> +
> +  checkTarget = "test-sbcl";
> +
> +  doCheck = true;

yes, it's necessary because `stdenv/setup` checkPhase only works with [`make check` and `make test`](https://github.com/marsam/nixpkgs/blob/c733722f9310744c89249d2e44b0cb170704d2dc/pkgs/stdenv/generic/setup.sh#L1060-L1067), and `shen-cl` makefile doesn't use those targets
