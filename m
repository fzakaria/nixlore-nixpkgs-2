From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.pbkdf: 1.1.0 -> 1.2.0
Date: Fri, 26 Aug 2022 13:10:45 +0000
Message-ID: <180725.rc956027485@nixpkgs.nixlore.dev>
In-Reply-To: <180725.rc916928970@nixpkgs.nixlore.dev>
References: <180725@nixpkgs.nixlore.dev> <180725.rc916928970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180725#discussion_r956027485
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pbkdf/default.nix b/pkgs/development/ocaml-modules/pbkdf/default.nix
> @@ -12,12 +12,13 @@ buildDunePackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "abeaumont";
> -    repo = "ocaml-pbkdf";
> +    repo = "ocaml-${pname}";
>      rev = version;
>      sha256 = "sha256-dGi4Vw+7VBpK/NpJ6zdpogm+E6G/oJovXCksJBSmqjI=";
>    };

On my understanding: `.tbz` files have metadata that is used in OCaml for version (check package's META file to understand). Ideally we should be fetching `.tbz` to retrieve the version metadata.

Note: In this particular case, the `.tbz` file for `1.2.0` is not available (only `1.1.0`). So it could be reversed until next release. On my opinion, this change is not worth it.

@vbgl Thoughts on @SuperSandro2000 feedback?
