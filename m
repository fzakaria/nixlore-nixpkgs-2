From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Mon, 27 Mar 2023 11:48:01 +0000
Message-ID: <223056.rc1149193725@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1148436088@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1148436088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1149193725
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

What I suggest is basically
- Parse the version from the pip file
- For each of the two packages, create an attrset which the keys are the version and the value is the hash and index it with the version you parsed from the pip file
- If upstream change the version in the requirements.txt then the build will fail in eval time and someone will have to put the hash of the new version in the attrset.
