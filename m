From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-colorschemes: add overlay to address hash issue
Date: Mon, 28 Feb 2022 10:26:52 +0000
Message-ID: <157622.rc815757708@nixpkgs.nixlore.dev>
In-Reply-To: <157622.rc796196909@nixpkgs.nixlore.dev>
References: <157622@nixpkgs.nixlore.dev> <157622.rc796196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157622#discussion_r815757708
X-GitHub-Login: SuperSandro2000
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

> * If we use the current proposed solution, but then the owner of the plugin becomes active again and adds any new commits, `nix` will complain of a hash mismatch, and the only solution will be to delete or update the overlay (depending on whether the original issue was fixed, likely by the upstream PR being merged).

It will only if the current hash is not available which it will be for a while.
