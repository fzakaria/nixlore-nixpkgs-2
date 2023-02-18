From: "jesseDMoore1994" <jesseDMoore1994@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.returns: init at 0.19.0
Date: Sat, 18 Feb 2023 16:05:41 +0000
Message-ID: <212049.rc1111054628@nixpkgs.nixlore.dev>
In-Reply-To: <212049.rc1095384720@nixpkgs.nixlore.dev>
References: <212049@nixpkgs.nixlore.dev> <212049.rc1095384720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212049#discussion_r1111054628
X-GitHub-Login: jesseDMoore1994
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/returns/default.nix b/pkgs/development/python-modules/returns/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    typing-extensions
> +  ];
> +
> +  # Tests cannot be run because they require data that isn't included in the
> +  # release tarball.
> +  checkPhase = "true";

Getting the tests working ended up being more challenging than I thought, there's a huge ball of dev-dependencies using [poetry as an intermediary](https://github.com/dry-python/returns/blob/master/.github/workflows/test.yml#L58). I'll give it a little bit more effort. I've got the tests working coverage tracking isn't working.
