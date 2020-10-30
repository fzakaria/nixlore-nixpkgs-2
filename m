From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Fri, 30 Oct 2020 18:39:29 +0000
Message-ID: <101265.c719729278@nixpkgs.nixlore.dev>
In-Reply-To: <101265@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#issuecomment-719729278
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto This broke `neovim.configure`, eg. a simple example doesn't load the specified plugins or rc file anymore. The config file is completely empty apart from `set nocompatible`.

```nix
with import ./. {};

neovim.override {
  configure = {
    packages.nix.start = with vimPlugins; [ ale deoplete-nvim ];
    customRC = ''
      echoe "Hello World!"
    '';
  };
}
```
