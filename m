From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: remove the optional symlinks in nvim wrapper
Date: Sun, 11 Sep 2022 17:05:21 +0000
Message-ID: <190812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190812
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The wrapper creates useless symlinks https://github.com/teto/nixpkgs/blob/75166c0ba937565478bf30cc07e7f87463399a2f/pkgs/applications/editors/neovim/wrapper.nix#L82, we could just let the g:xxx_host_prog point directly at the binary.
For instance: 
```
      + optionalString withPython3 ''
        makeWrapper ${python3Env.interpreter} $out/bin/nvim-python3 --unset PYTHONPATH
      ''
      + optionalString (rubyEnv != null) ''
        ln -s ${rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby
      ''
      + optionalString withNodeJs ''
        ln -s ${nodePackages.neovim}/bin/neovim-node-host $out/bin/nvim-node
```

Also we should make it possible to pass nodeEnv as well see https://discourse.nixos.org/t/install-neovim-with-specific-node-version/21604/3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190812
