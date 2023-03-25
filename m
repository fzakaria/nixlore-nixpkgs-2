From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Sat, 25 Mar 2023 21:30:57 +0000
Message-ID: <223056.rc1148436088@nixpkgs.nixlore.dev>
In-Reply-To: <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.patch.7493289d0387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1148436088
X-GitHub-Login: lucasew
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

In the main repo [there is a requirements.txt](https://github.com/ms-jpq/coq_nvim/blob/coq/requirements.txt) file. This requirements list which commit of those two packages it is using.

You should use that.

You can use a attrset which the keys are the rev commits and the values are the tarball hashes so if the requirements.txt changes in the future the build will break explicitly instead of just using the older version because the hash didn't change.
