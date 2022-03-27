From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.invocations: init at 2.6.0
Date: Sun, 27 Mar 2022 10:58:58 +0000
Message-ID: <165911.rc835888994@nixpkgs.nixlore.dev>
In-Reply-To: <165911.patch.5e7bced95e9e@nixpkgs.nixlore.dev>
References: <165911@nixpkgs.nixlore.dev> <165911.patch.5e7bced95e9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165911#discussion_r835888994
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/invocations/default.nix b/pkgs/development/python-modules/invocations/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      --replace "semantic_version>=2.4,<2.7" "semantic_version" \
> +      --replace "tabulate==0.7.5" "tabulate"
> +  '';
> +
> +  propagatedBuildInputs = [ blessings invoke releases semantic-version tabulate twine ];
> +
> +  # There's an error loading the test suite: https://gist.github.com/samuela/ade41eb30b3029b5f4b706d7c012b2bd.
> +  doCheck = false;

```suggestion
  doCheck = false;

  pythonImportsCheck = [
    "invocations"
  ];
```
