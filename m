From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: customRC causes regular config files not to be imported
Date: Sat, 25 Jul 2020 15:10:10 +0000
Message-ID: <93825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93825
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find it rather surprising, that when I do:
```nix
{
  # ...
  environment.systemPackages = with pkgs; [
    (neovim.override {
       configure = {  customRC = "...<some vim commands>..."; };
    })
  ];
}
```
and have a global neovim config in `/etc/...` and/or a user one in `~/.config/nvim/init.vim`, both are no longer loaded because of this line: https://github.com/NixOS/nixpkgs/blob/d800d1e884ebdc1f81f1f797d797c489ce61538f/pkgs/applications/editors/neovim/wrapper.nix#L128

Can we either change that or at least have some form of warning or hint?

Note that the current situation means, there is no way for a normal user to have a custom neovim configuration, short of using the `-u <path to config>` option every time they start neovim.

I know, I can put something like `source $HOME/.config/nvim/init.vim` in the `customRC` string, but it took me quite some time to figure out what was going on.

@manveru @rvolosatovs @ma27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93825
