From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Mon, 28 Feb 2022 18:07:55 +0000
Message-ID: <156533.rc816131282@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc814992732@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc814992732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r816131282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -475,26 +474,54 @@ rec {
> [...]
> -          else if nrOptions != 0 then
> -            let
> -              firstOption = findFirst (m: isOption m.options) "" decls;
> -              firstNonOption = findFirst (m: !isOption m.options) "" decls;
> -            in
> -              throw "The option `${showOption loc}' in `${firstOption._file}' is a prefix of options in `${firstNonOption._file}'."
> +          else if optionDecls != [] then
> +              if (lib.head optionDecls).options.type.name == "submodule"

Previously the order of modules only had an influence on the specific files mentioned in the error message, but the error message stayed the same. This PR would make the error message variety itself change.
