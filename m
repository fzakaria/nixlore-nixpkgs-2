From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Mon, 27 Mar 2023 11:41:59 +0000
Message-ID: <223056.rc1149187420@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1148436088@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1148436088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1149187420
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

Indeed, we should have the same version as in the requirements.txt file.
Here is my attempt.
I have not really understood your attrs proposition...
`passthru.python3Dependencies` should be a list right ?
