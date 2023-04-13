From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.coq_nvim: add python dependencies
Date: Thu, 13 Apr 2023 01:27:20 +0000
Message-ID: <223056.rc1164835825@nixpkgs.nixlore.dev>
In-Reply-To: <223056.rc1148436088@nixpkgs.nixlore.dev>
References: <223056@nixpkgs.nixlore.dev> <223056.rc1148436088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223056#discussion_r1164835825
X-GitHub-Login: AndersonTorres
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

> 



> If that is the case, we shouldn't even use them in nixpkgs. Or set the license to `unfree`, because this is basically what they are.

Or we can ask them to clarify the licensing issues.
