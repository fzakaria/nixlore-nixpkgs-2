From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Thu, 13 Apr 2023 02:00:49 +0000
Message-ID: <206763.rc1164881223@nixpkgs.nixlore.dev>
In-Reply-To: <206763.rc1164794566@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev> <206763.rc1164794566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1164881223
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -109,39 +115,46 @@ let
> [...]
> +    urls = map (up: "${up}/tlpkg/texlive.tlpdb.xz") urlPrefixes;
>      hash = "sha256-vm7DmkH/h183pN+qt1p1wZ6peT2TcMk/ae0nCXsCoMw=";
>    };
>  
> -  tlpdb-nix = runCommand "tlpdb.nix" {
> -    inherit tlpdb;
> +  tlpdbNix = runCommand "tlpdb.nix" {
> +    inherit tlpdbxz;

There doesn't appear to be a pretty way to hide derivations.

the best solutions I can think of are
- nesting it inside another attr-set without `recurseForDerivations` attribute (like `pkgs.texlive.updater.tlpdbNix`). The derivations for the fixed hashes from the other PR could also be inserted there.
- moving it to the tests. After all, this is the only place where it is used aside from the manual invocation when updating. But reading something like „run `cp $(nix-build ../../../.. -A tests.texlive.tlpdbNix) tlpdb.nix`“ in the update instructions might also  cause confusion.

Also possible, but imho even worse:
- hiding it as the return value of a constant function.
- hiding it in a list
- hiding it as a passthru-attribute of one of the mostly unrelated derivations
- making it completely inaccessible via the pkgs datastructure (as before).
