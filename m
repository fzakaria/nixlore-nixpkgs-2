From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: fix broken packages
Date: Sun, 20 Mar 2022 16:13:43 +0000
Message-ID: <162745.rc830639144@nixpkgs.nixlore.dev>
In-Reply-To: <162745.rc830610681@nixpkgs.nixlore.dev>
References: <162745@nixpkgs.nixlore.dev> <162745.rc830610681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162745#discussion_r830639144
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/facile/default.nix b/pkgs/development/ocaml-modules/facile/default.nix
> @@ -1,18 +1,19 @@
> [...]
>      url = "https://github.com/Emmanuel-PLF/facile/releases/download/${version}/facile-${version}.tbz";
>      sha256 = "0jqrwmn6fr2vj2rrbllwxq4cmxykv7zh0y4vnngx29f5084a04jp";
>    };
>  
>    doCheck = true;
>  
> +  useDune2 = lib.versionAtLeast ocaml.version "4.12";
> +  postPatch = lib.optionalString (lib.versionAtLeast ocaml.version "4.12") "dune upgrade";

That's much smarter, changed both facile and nonstd
