From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-5.2.0 build on unstable possibly broken.
Date: Wed, 03 Feb 2021 21:08:52 +0000
Message-ID: <111651.c772824303@nixpkgs.nixlore.dev>
In-Reply-To: <111651@nixpkgs.nixlore.dev>
References: <111651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111651#issuecomment-772824303
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using [modified (see link for ref.)](https://discourse.nixos.org/t/better-way-to-use-nixpkgs-git-repo/6376/5) [default.nix](https://github.com/Mic92/nixos-shell/blob/ce3bbd0202008d2b26f36f989a20aeeba5d911ed/default.nix):
> 
> ```
> let
>   originNixpkgs = #import ./nixpkgs.nix;
> (builtins.fetchTarball {url="https://github.com/NixOS/nixpkgs/archive/9e403b19a1444b373874b6e9efdd728613c6badc.tar.gz"; sha256="13vaja71pspnnq5hbdidn1m3p6jx1rh0bhcqpng4ym2k19i54k1q";});
>   originPkgs = import originNixpkgs {};
>   nixpkgsPatches = [
>       {
>          name = "nixpkgs-qemu-5.2.0-desktop.patch";
>          url = "https://gist.githubusercontent.com/573/29b1ad750bd88102177e8dcdfcaf540e/raw/0cb9ddfb8ac4d50ef4e6e290aacb7fa4bbdf0b7c/qemu-5.2.0-111651.patch";
> 	 sha256 = "sha256:1dixygyrdjaaqpvy04wb4jxvj8lxg8s0v9kmwbx4az2xvg18cyl1";
>       }
> ];
>   localNixpkgsPatches = [
>   ];
>   nixpkgs = originPkgs.stdenv.mkDerivation {
>     name = "nixpkgs-patched";
>     src = originNixpkgs;
>     phases = [ "unpackPhase" "patchPhase" ];
>     patches = map originPkgs.fetchpatch nixpkgsPatches ++ localNixpkgsPatches;
>     postPatch = ''
>       patch=$(printf '%s\n' ${builtins.concatStringsSep " " (map (p: p.sha256) nixpkgsPatches)} |
>         sort | sha256sum | cut -c -7)
>       mv $PWD $out
>       echo "+patch-$patch" >$out/.version-suffix
>     '';
>   };
>   pkgs = import nixpkgs {
>     config = {}; # Make the config pure, ignoring user's config.
>     #overlays = import ./overlays.nix;
>   };
> in
> pkgs.stdenv.mkDerivation {
>   name = "nixos-shell";
>   src = ./.;
>   buildInputs = [ pkgs.bash ];
>   preConfigure = ''
>     export PREFIX=$out
>   '';
> }
> ```
> 
> I got now
> 
> > @nix { "action": "setPhase", "phase": "unpackPhase" }
> > unpacking sources
> > unpacking source archive /nix/store/jhqf85cicnqwbp7lxyf82z3qa6gl0jpm-source
> > source root is source
> > @nix { "action": "setPhase", "phase": "patchPhase" }
> > patching sources
> > applying patch /nix/store/af37i75c1qyra42k0bdn4mhd4ci7j2gj-nixpkgs-qemu-5.2.0-desktop.patch
> > patching file pkgs/applications/virtualization/qemu/default.nix
> > patch unexpectedly ends in middle of line
> > Hunk #1 FAILED at 143.
> > 1 out of 1 hunk FAILED -- saving rejects to file pkgs/applications/virtualization/qemu/default.nix.rej

Got the patch to be applied via `git format-patch` or say it is applied though not to the right set of nixpkgs. Have a suspicion it to do with using nixpkgs twice in the expression cited above. Where it says `nixpkgs =` should rather use `nixpkgsPatched =` and stick to that new identifier.
