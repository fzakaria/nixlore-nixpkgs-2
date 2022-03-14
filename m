From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-colorschemes: add overlay to address hash issue
Date: Mon, 14 Mar 2022 23:11:33 +0000
Message-ID: <157622.rc826451997@nixpkgs.nixlore.dev>
In-Reply-To: <157622.rc796196909@nixpkgs.nixlore.dev>
References: <157622@nixpkgs.nixlore.dev> <157622.rc796196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157622#discussion_r826451997
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -810,6 +810,16 @@ self: super: {
> [...]
>  
> +  # Due to case-sensitivety issues, the hash differs on Darwin systems, see:
> +  # https://github.com/NixOS/nixpkgs/issues/157609
> +  vim-colorschemes = super.vim-colorschemes.overrideAttrs (old: {
> +    src = old.src.overrideAttrs (_: {
> +      sha256 = if stdenv.isDarwin
> +        then "0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5"
> +        else "1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416";

@SuperSandro2000, @jonringer, alrighty, I finally got back around to this.

As far as I can tell, when overriding `src` the attributes we have to work with are the result of calling `fetchurl` (which is called from `fetchzip` which itself is called by `fetchFromGitHub`). So `fetchurl` doesn't use the generic builder, and its builder doesn't have an `unpack` phase let alone a `postUnpack` phase, the only thing we have to work with is its `postFetch` phase.

I got things working by appending `rm $out/colors/darkBlue.vim` to `postFetch` on non-`darwin` systems. We can't also run that command on `darwin` systems, because it removes `darkblue.vim` (without the capital **B**) due to case-insensitivity.

I've tested on both my macOS machine as well as my NixOS machine, and the hashes now matched on both.
