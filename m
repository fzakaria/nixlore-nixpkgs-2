From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ml-collections: init at 0.1.0
Date: Sat, 18 Sep 2021 22:43:07 +0000
Message-ID: <137768.rc711650567@nixpkgs.nixlore.dev>
In-Reply-To: <137768.rc708079980@nixpkgs.nixlore.dev>
References: <137768@nixpkgs.nixlore.dev> <137768.rc708079980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137768#discussion_r711650567
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +let
> +  requirements = fetchurl {
> +    url = "https://raw.githubusercontent.com/google/ml_collections/7f749a281c69f9d0b339c05ecb94b80d95029f25/requirements.txt";
> +    sha256 = "1xb351hiscj4zmajfkql3swpacdp6lmz8iwdvwwdx2zqw9a62zps";
> +  };
> +  requirements-test = fetchurl {
> +    url = "https://raw.githubusercontent.com/google/ml_collections/7f749a281c69f9d0b339c05ecb94b80d95029f25/requirements-test.txt";

I just tried refactoring to fetchpatch https://github.com/google/ml_collections/pull/9 instead of copying in the files manually. Unfortunately, this does no good since the current pypi releases still do not include requirements.txt. I would fetchFromGitHub except that they don't have any of the releases tagged at the moment. See https://github.com/google/ml_collections/issues/8.
