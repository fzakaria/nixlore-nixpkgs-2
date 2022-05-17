From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim add checks
Date: Tue, 17 May 2022 19:56:38 +0000
Message-ID: <173312.rc875211091@nixpkgs.nixlore.dev>
In-Reply-To: <173312.rc874299384@nixpkgs.nixlore.dev>
References: <173312@nixpkgs.nixlore.dev> <173312.rc874299384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173312#discussion_r875211091
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -2143,7 +2143,7 @@ final: prev:
>      meta.homepage = "https://github.com/nvim-lua/diagnostic-nvim/";
>    };
>  
> -  diffview-nvim = buildVimPluginFrom2Nix {

There is an heuristic on master: if there exists a lua package with the same name then it's a neovim plugin. 
In this MR I've added a whitelist to help me play a bit with better neovim plugin management. In this peculiar case, I've added diffview-nvim to be able to run the neovim check hook.
