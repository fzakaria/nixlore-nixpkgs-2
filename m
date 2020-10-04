From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel --update nixos removes nixos-20.09 channel
Date: Sun, 04 Oct 2020 13:31:21 +0000
Message-ID: <99552.c703256345@nixpkgs.nixlore.dev>
In-Reply-To: <99552@nixpkgs.nixlore.dev>
References: <99552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99552#issuecomment-703256345
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimized to an issue with nix-channel only:
```
#  set -x; nix-channel --remove nixos-20.09 ; nix-channel --add https://nixos.org/channels/nixos-20.09 nixos-20.09 ; nix-channel --update; nix-instantiate --find-file nixos-20.09; nix-channel --update nixos ; nix-instantiate --find-file nixos-20.09 ; set +x
 -zsh:69> nix-channel --remove nixos-20.09
 -zsh:69> nix-channel --add https://nixos.org/channels/nixos-20.09 nixos-20.09
 -zsh:69> nix-channel --update
unpacking channels...
 -zsh:69> nix-instantiate --find-file nixos-20.09
/root/.nix-defexpr/channels/nixos-20.09
 -zsh:69> nix-channel --update nixos
unpacking channels...
 -zsh:69> nix-instantiate --find-file nixos-20.09
error: file 'nixos-20.09' was not found in the Nix search path (add it using $NIX_PATH or -I)
 -zsh:69> set +x
```
