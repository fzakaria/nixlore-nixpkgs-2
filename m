From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Fri, 25 Feb 2022 23:59:34 +0000
Message-ID: <156533.rc815228219@nixpkgs.nixlore.dev>
In-Reply-To: <156533.rc814992732@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.rc814992732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r815228219
X-GitHub-Login: roberth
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

Yeah, I've inherited this flaw from the existing code.
Might have a look later, but not sure if this needs to be scoped in.
