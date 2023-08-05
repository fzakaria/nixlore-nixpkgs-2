From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sat, 05 Aug 2023 15:15:51 +0000
Message-ID: <236382.rc1285073466@nixpkgs.nixlore.dev>
In-Reply-To: <236382.rc1225910593@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.rc1225910593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1285073466
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5003,7 +5005,8 @@ with pkgs;
>    texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
>  
>    # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
> -  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
> +  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive/frozen.nix { });

@apfelkuchen6 now that the binary containers are in, what do you think of refactoring the packages in `texlivePackages`? Presumably with `tlpdb.nix` and `fixed-hashes.nix` in a separate `texlive-packages/` folder, while `texlive` keeps the combine machinery in place. The Nix expressions to build the packages should probably stay under `texlive`, e.g. `texlive.buildPackage`. Priority should be to make the entire thing easy to override, something which is currently very hard.

You have a few pieces here already – shall we start from those? Say with a new 0-rebuild PR?
