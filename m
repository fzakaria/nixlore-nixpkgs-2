From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: fix vim-plug plugins
Date: Fri, 01 Oct 2021 05:16:51 +0000
Message-ID: <138349.c931906238@nixpkgs.nixlore.dev>
In-Reply-To: <138349@nixpkgs.nixlore.dev>
References: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349#issuecomment-931906238
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That actually broke things like:
```
    vimConfigured = nixpkgs.neovim.override {
      withRuby = false;
      configure = {
        customRC = ''
          set mouse=
          let g:rustfmt_autosave = 1
        '';

        plug.plugins = with nixpkgs.vimPlugins; [
          rust-vim
          syntastic
        ];
      };
    };
```

I get a plug path in the vim config that does not exists. It seems to work fine when I revert this PR.
