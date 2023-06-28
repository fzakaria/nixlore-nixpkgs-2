From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: init at 2.3.21
Date: Wed, 28 Jun 2023 03:27:26 +0000
Message-ID: <239499.rc1244620981@nixpkgs.nixlore.dev>
In-Reply-To: <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
References: <239499@nixpkgs.nixlore.dev> <239499.patch.082e33ccdea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239499#discussion_r1244620981
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyenv/default.nix b/pkgs/development/tools/pyenv/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-+rMkbrRSQBHX9qdifIpdLmQ8Uk39ott0xyJTD/mb+9w=";
> +  };
> +
> +  configureScript = "src/configure";
> +
> +  makeFlags = ["-C" "src"];
> +
> +  installPhase = ''

We can use `installShellFiles` to install completions and man pages that the upstream provides.
