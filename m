From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Tue, 11 Apr 2023 20:47:26 +0000
Message-ID: <223056.rc1163314217@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1148436088@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1148436088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1163314217
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -301,6 +301,45 @@ self: super: {
>      dependencies = with self; [ completion-nvim nvim-treesitter ];
>    });
>  
> +  coq_nvim = super.coq_nvim.overrideAttrs (old: {
> +    passthru.python3Dependencies = ps: [
> +      ps.pynvim
> +      ps.pyyaml
> +      (ps.buildPythonPackage {

> So I would undo those changes and go back to using the `ps.pynvim` and `ps.pyyaml` currently packaged in nixpkgs. Also it would be interesting to package `std2` as a proper derivation.

As you want. For `pyyaml`, I am already using the version of nixpkgs as is.
For the other two dependencies (`pynvim_pp` and `std2`), I could make separate commits to package them properly.
None of them are currently in nixpkgs.
