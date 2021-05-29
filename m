From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Sat, 29 May 2021 12:56:48 +0000
Message-ID: <120445.c850829281@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-850829281
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what you mean by nightly but you can revert the MR in a local checkout or merge the linked fix.
I try to test various combination but the one I test most is the one used by home-manager thaat looks like that:
```
neovim = let
    neovimConfig = pkgs.neovimUtils.makeNeovimConfig {
      inherit (cfg)
        extraPython3Packages withPython3 extraPythonPackages withPython
        withNodeJs withRuby viAlias vimAlias;
      customRC = cfg.extraConfig;
      configure = cfg.configure;
    };
in
  wrapNeovimUnstable neovim-unwrapped neovimConfig
```
