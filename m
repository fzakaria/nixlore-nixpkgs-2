From: "joshuachp" <joshuachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.neovim: init
Date: Sun, 19 Mar 2023 16:17:21 +0000
Message-ID: <98506.rc1141404489@nixpkgs.nixlore.dev>
In-Reply-To: <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
References: <98506@nixpkgs.nixlore.dev> <98506.patch.76cecfeda0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98506#discussion_r1141404489
X-GitHub-Login: joshuachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
> @@ -0,0 +1,165 @@
> [...]
> +    environment.variables = { EDITOR = mkOverride 900 "nvim"; };
> +
> +    programs.neovim.finalPackage = pkgs.wrapNeovim cfg.package {
> +      inherit (cfg) viAlias vimAlias;
> +      configure = cfg.configure // {
> +
> +        customRC = (cfg.configure.customRC or "") + ''
> +          set runtimepath^=${runtime}/etc

Is there a reason why this appends the `/etc` and not just the runtime path? 

Since, as far as I can tell, the runtime in the config attribute sets them directly in the path and not in etc. For example, for a tree-sitter parser need to put them in the `etc/parser/foo.so` to make it work.
