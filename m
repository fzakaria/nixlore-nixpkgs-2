From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-colorschemes: add overlay to address hash issue
Date: Tue, 01 Feb 2022 02:14:32 +0000
Message-ID: <157622.rc796219954@nixpkgs.nixlore.dev>
In-Reply-To: <157622.rc796196909@nixpkgs.nixlore.dev>
References: <157622@nixpkgs.nixlore.dev> <157622.rc796196909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157622#discussion_r796219954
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

Regarding removing the file, I'm not sure. I tried making the change, and setting the hash to `""` in `generated.nix` so that `nix` would tell me which hash it was expecting, and it continued to expect the two different hashes on my Darwin and Linux systems respectively. Maybe I'm confused ¯\_(ツ)_/¯.

Regardless between doing that and switching to the PR ref, I think I'd prefer using the PR ref.

However, I think it might be the case the current solution in the PR is the best way to go. Here's my thinking (which might be missing some important consideration):
* If using `postUnpack` works, but then the PR is later merged on the upstream repo, the overlay will hang around like a barnacle until someone notices it and realizes it can be removed. I have some esthetic that doesn't like this cruft accumulating silently.
* If we switch to using the PR ref, but then the owner of the repo becomes active again and merges the PR and makes other updates, someone will have to notice this and update the `vim-plugin-names` file to point to the `master` branch again. The same esthetic from the last bullet doesn't like that the plugin could become silently out of date if this happens.
* If we use the current proposed solution, but then the owner of the plugin becomes active again and adds any new commits, `nix` will complain of a hash mismatch, and the only solution will be to delete or update the overlay (depending on whether the original issue was fixed, likely by the upstream PR being merged).

Thoughts?
