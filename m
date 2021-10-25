From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylint-exit: init at 1.2.0
Date: Mon, 25 Oct 2021 08:35:04 +0000
Message-ID: <136277.rc735375744@nixpkgs.nixlore.dev>
In-Reply-To: <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
References: <136277@nixpkgs.nixlore.dev> <136277.patch.fb37aecd66d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136277#discussion_r735375744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pylint-exit/default.nix b/pkgs/development/tools/pylint-exit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  TRAVIS_TAG = version;
> +
> +  checkInputs = [ coverage ];
> +
> +  checkPhase = ''
> +    coverage run -m doctest pylint_exit.py
> +  '';
> +

```suggestion
  checkPhase = ''
    doctest pylint_exit.py
  '';

```
We don't care about coverage, it only takes longer to run the tests.
