From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu-5.2.0 build on unstable possibly broken.
Date: Tue, 02 Feb 2021 23:17:51 +0000
Message-ID: <111651.c772081867@nixpkgs.nixlore.dev>
In-Reply-To: <111651@nixpkgs.nixlore.dev>
References: <111651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111651#issuecomment-772081867
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seem to not get applied for starters. Can sbd help pls.
>
> ```
> let
> nixpkgs = import <nixpkgs> {
>    overlays = [ (final: prev: {
>      qemu = prev.qemu.overrideAttrs (old: {
>         name = "my-patched-qemu-${old.version}";
>     patches = (old.patches or []) ++ [
>       (prev.fetchpatch {
>         url = "https://gist.githubusercontent.com/573/29b1ad750bd88102177e8dcdfcaf540e/raw/0cb9ddfb8ac4d50ef4e6e290aacb7fa4bbdf0b7c/qemu-5.2.0-111651.patch";
>         # nix-hash --flat --type sha256 qemu-5.2.0-111651.patch
> 	sha256 = "92e8305303f86e559eaaf989a3a8617dbbad2fb8c51772e4ebd6334d93569700";	#"0mw0ramg4ydqdqs33kw9m0rjvw5fvfa0scsq753pn7biwx6gx9hx";
>       })
>     ];
>     });
>   })];
> }; in
> with nixpkgs;
> stdenv.mkDerivation {
>   name = "nixos-shell";
>   src = ./.;
>   buildInputs = [ bash ];
>   preConfigure = ''
>     export PREFIX=$out
>   '';
> }
> ```
This is not a patch for qemu but for nixpkgs.
