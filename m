From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_could_not_dynamically_open_plugin_file_=E2=80=A6_lib?= =?utf-8?q?nix=5Fdoc=5Fplugin.so?=
Date: Wed, 14 Jun 2023 03:50:45 +0000
Message-ID: <237637.c1590420224@nixpkgs.nixlore.dev>
In-Reply-To: <237637@nixpkgs.nixlore.dev>
References: <237637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237637#issuecomment-1590420224
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings @tdillenburg 

Is my understanding correct 

- you had previously `nix.extraOptions = "plugin-files = ${pkgs.nix-doc}/lib/libnix_doc_plugin.so";` in your nixos configuration ?
- after recent upgrade nix commands eg `nix-env` dont work  because of ABI incompatibility when it tries to load nix-doc?

if that's the case, and we are confident that removing `plugin-files = ${pkgs.nix-doc}/lib/libnix_doc_plugin.so` from nix.conf will solve the issue, then you can just copy the nix.conf over that symlink and edit it manually.


```
cd /etc/nix
sudo rm nix.conf 
sudo cp /etc/static/nix/nix.conf .
ls
sudo nvim nix.conf   # or editor of your choice, the file is read only so you will need to use `:w!` for neovim
```

If that fixes nix, the after next nixos-rebuild /etc/nix/nix.conf will be restored to correct symlink

Hopefully this helps
