From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.cmarkgfm: 0.5.2 -> 0.5.3
Date: Thu, 25 Mar 2021 23:05:43 +0000
Message-ID: <116308.rc601894327@nixpkgs.nixlore.dev>
In-Reply-To: <116308.patch.92a955754d19@nixpkgs.nixlore.dev>
References: <116308@nixpkgs.nixlore.dev> <116308.patch.92a955754d19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116308#discussion_r601894327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semver/default.nix b/pkgs/development/python-modules/semver/default.nix
> @@ -1,27 +1,34 @@
> [...]
> -  checkInputs = [ pytestCheckHook pytestcov ];
> +  checkInputs = [
> +    pytest-cov
> +    pytestCheckHook
> +  ];
> +
> +  # Confuses source vs dist imports in pytest
> +  preCheck = "rm -r dist";

```suggestion
  preCheck = ''
    rm -r dist
  '';
```
