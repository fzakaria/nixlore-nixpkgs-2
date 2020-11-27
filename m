From: "Aptrug" <Aptrug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-easyclip: init at 2019-02-18
Date: Fri, 27 Nov 2020 12:48:14 +0000
Message-ID: <101998.c734819584@nixpkgs.nixlore.dev>
In-Reply-To: <101998@nixpkgs.nixlore.dev>
References: <101998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101998#issuecomment-734819584
X-GitHub-Login: Aptrug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, I cannot merge conflicts since I deleted nixpkgs repository fork after I discovered that I can just install missing Vim plugins with home-manager using something like this:

```
  neovim = {
    plugins = let customPlugins = {
      vim-easyclip = pkgs.vimUtils.buildVimPlugin {
        pname = "vim-easyclip";
        version = "2019-02-18";
        src = pkgs.fetchFromGitHub {
          owner = "svermeulen";
          repo = "vim-easyclip";
          rev = "f1a3b95463402b30dd1e22dae7d0b6ea858db2df";
          sha256 = "1y308y4czdzj9ppb0pnc8mkdd393wpwpncvki88aphicjzvw4498";
        };
        meta.homepage = "https://github.com/svermeulen/vim-easyclip/";
      };
    }; in
      with pkgs.vimPlugins // customPlugins; [
        vim-easyclip
      ];
  };
```

So I'm closing this. Sorry for the noise.
