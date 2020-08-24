From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Mon, 24 Aug 2020 15:45:47 +0000
Message-ID: <95870.c679207102@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-679207102
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kristoff3r, thanks for your feedback!

The way I described the `tmux` setup is a bit bogus...

Here is a more accurate test process:
```
tmux

nix-shell -p "with import <nixpkgs> {}; pkgs.python3Packages.pwntools"
python script.py $(which cat)
# This should have created a new pane with a `gdb` instance.

# Quit GDB, exit the nix-shell (but not the tmux session!)

nix-shell -p "with import <nixpkgs> {}; pkgs.python3Packages.pwntools.override{ debugger = pkgs.pwndbg; }"
python script.py $(which cat)
# This should have created a new pane with a `pwndbg` instance.
```
As for the error you encountered, I could not reproduce it...
