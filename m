From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: init at 2.3.21
Date: Wed, 28 Jun 2023 03:20:50 +0000
Message-ID: <239499.rc1244617984@nixpkgs.nixlore.dev>
In-Reply-To: <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
References: <239499@nixpkgs.nixlore.dev> <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239499#discussion_r1244617984
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyenv/default.nix b/pkgs/development/tools/pyenv/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pyenv";
> +    repo = "pyenv";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-+rMkbrRSQBHX9qdifIpdLmQ8Uk39ott0xyJTD/mb+9w=";
> +  };
> +
> +  configureScript = "src/configure";

The configure script [has shebangs](https://github.com/pyenv/pyenv/blob/a2dff4809b8a7c387f26f6f5760c97959fdc940c/src/configure#L1) and cannot be built on Linux as is, so it is necessary to run patchShebangs.
