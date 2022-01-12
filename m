From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: Add vim-addon-nix to show broken build
Date: Wed, 12 Jan 2022 03:05:36 +0000
Message-ID: <154560.c1010584832@nixpkgs.nixlore.dev>
In-Reply-To: <154560@nixpkgs.nixlore.dev>
References: <154560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154560#issuecomment-1010584832
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a bug with our pathogen implementation in pkgs/misc/vim-plugins/vim-utils.nix . I suspect few people use it if you are the first to trigger the issue. I actually would like to get rid of these alternate implementations since now vim has packages they bring little value while adding maintainance overhead. But anyone feel free to submit a PR if you use pathogen and want to keep using it. 
It's possible this bug is different than your original one with remote plugins though. 

Try with
```
  test_nvim_with_remote_plugin = neovim.override {
    extraName = "-pathogen-remote";
    configure.packages.foo.start = with vimPlugins; [ deoplete-nvim ];
  };
```
