From: "oati" <oati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: `idris2-lsp` - Idris 2 Language Server
Date: Mon, 04 Dec 2023 02:31:56 +0000
Message-ID: <214412.c1837743005@nixpkgs.nixlore.dev>
In-Reply-To: <214412@nixpkgs.nixlore.dev>
References: <214412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214412#issuecomment-1837743005
X-GitHub-Login: oati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the best way to approach this would be to improve the `idris2` derivation.
> 
> I think `idris2` should be self-hosted by default, though I'm not sure what the best way to achieve this would be in nixpkgs. For self-hosting, the [Idris2 flake](https://github.com/idris-lang/Idris2/blob/main/flake.nix) uses a [derivation with an optional dependency](https://github.com/idris-lang/Idris2/blob/main/nix/package.nix) `idris2Bootstrap` to toggle the equivalent of this:
> 
> ```nix
> pkgs.idris2.overrideAttrs (oldAttrs: {
>   nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.idris2 ];
>   buildFlags = [ ]; # replaces [ "bootstrap" "SCHEME=scheme" ]
> })
> ```
> 
> We could maybe use a `selfhosted ? true` flag with a "self-dependency," but I don't know enough nix to know if that will work, or if there are better ways of doing it in nixpkgs.
> 
> We could use [multiple outputs](https://nixos.org/manual/nixpkgs/stable/#chap-multiple-output) for the `idris2-api`, and for docs and shell completions while we're at it.
> 
> Build commands: https://github.com/idris-lang/Idris2/blob/main/INSTALL.md

Pinging the maintainers of the `idris2` package.
@fabianhjr @wchresta
