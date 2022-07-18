From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackage.odoc: 1.5.3 -> 2.1.1
Date: Mon, 18 Jul 2022 07:25:41 +0000
Message-ID: <181884.rc923037741@nixpkgs.nixlore.dev>
In-Reply-To: <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
References: <181884@nixpkgs.nixlore.dev> <181884.patch.d4b86aa95654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181884#discussion_r923037741
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/odoc/default.nix b/pkgs/development/ocaml-modules/odoc/default.nix
> @@ -1,25 +1,35 @@
> [...]
>      url = "https://github.com/ocaml/odoc/releases/download/${version}/odoc-${version}.tbz";
> -    sha256 = "0idzidmz7y10xkwcf4aih0mdvkipxk1gzi4anhnbbi2q2s0nzdzj";
> +    sha256 = "sha256-9XTb0ozQ/DorlVJcS7ld320fZAi7T+EhV/pTeIT5h/0=";
>    };
>  
> -  useDune2 = true;
> +  # dune 3 is required for tests to pass
> +  duneVersion = if lib.versionAtLeast ocaml.version "4.08" then "3" else "2";

```suggestion
  duneVersion = if doCheck then "3" else "2";
```

This would be consistent with the comment.
