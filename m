From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.octo-nvim: init at 2022-01-13
Date: Sun, 16 Jan 2022 20:06:06 +0000
Message-ID: <155181.c1013942996@nixpkgs.nixlore.dev>
In-Reply-To: <155181@nixpkgs.nixlore.dev>
References: <155181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155181#issuecomment-1013942996
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is an alias. Let's use the correct attribute ("vim2nix") in pkgs/test/vim/default.nix: 

```
  ### vim tests
  ##################
  vim_with_vim2nix = vim_configurable.customize {
    name = "vim"; vimrcConfig.vam.pluginDictionaries = [ "vim-addon-vim2nix" ];
  };
```

Not sure why it fails though.
