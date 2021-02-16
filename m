From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-sha: init at 1.13
Date: Tue, 16 Feb 2021 13:32:23 +0000
Message-ID: <113221.rc576824585@nixpkgs.nixlore.dev>
In-Reply-To: <113221.patch.ab441379e173@nixpkgs.nixlore.dev>
References: <113221@nixpkgs.nixlore.dev> <113221.patch.ab441379e173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113221#discussion_r576824585
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sha/default.nix b/pkgs/development/ocaml-modules/sha/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  useDune2 = true;
> +
> +  src = fetchgit {
> +    url = "https://github.com/arthurteisseire/ocaml-${pname}.git";
> +    sha256 = "1nfirappw3kspf45vp6f78lg36ksk30d7b2c7ymzqw71hybazs26";
> +    rev = "355de5cba805b2d79e51a2636c2056e72f3f1136";
> +  };

Why are you using your fork instead of the upstream repository? If any patches need to be added, please use the upstream repository and add the necessary patches via `patches` and `fetchpatch` (and ideally PR your changes to upstream).

Also it is best to use the release tarball as it has some preprocessing done like setting version numbers in appropriate places. 

```suggestion
  src = fetchurl {
    url = "https://github.com/djs55/ocaml-${pname}/releases/download/v${version}/${pname}-v${version}.tbz";
    sha256 = "00z2s4fsv9i1h09rj5dy3nd9hhcn79b75sn2ljj5wihlf4y4g304";
  };
```
