From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pandoc-include: init at 1.2.0
Date: Sat, 26 Mar 2022 23:10:12 +0000
Message-ID: <164552.rc835822599@nixpkgs.nixlore.dev>
In-Reply-To: <164552.patch.8d184980ea63@nixpkgs.nixlore.dev>
References: <164552@nixpkgs.nixlore.dev> <164552.patch.8d184980ea63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164552#discussion_r835822599
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pandoc-include/default.nix b/pkgs/tools/misc/pandoc-include/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-kuxud7m+sWcNqE8A+Fwb8ATgiUwxQvHeYBTyw1UzX4U=";
> +  };
> +
> +  propagatedBuildInputs = [ natsort panflute ];
> +
> +  doCheck = false;

If the package has no check phase you don't need to disable it: Nix will simply skip it.
The repository does have tests, but need pandoc and latex which seems a bit excessive.
As a lightweight alternative you can do:
```suggestion
  pythonImportsCheck = [ "pandoc_include.main" ];
```
