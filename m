From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix channels do not work the first time for a new user account
Date: Tue, 28 Jul 2020 13:42:14 +0000
Message-ID: <94078.c665047824@nixpkgs.nixlore.dev>
In-Reply-To: <94078@nixpkgs.nixlore.dev>
References: <94078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94078#issuecomment-665047824
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work every single time, this is an easy issue to reproduce :)
```
ak@sino ~> nix-channel --list
ak@sino ~> nix-channel --add https://nixos.org/channels/nixos-19.09 test
ak@sino ~> nix-channel --update
unpacking channels...
created 1 symlinks in user environment
ak@sino ~> nix-channel --list
test https://nixos.org/channels/nixos-19.09
ak@sino ~> echo $NIX_PATH
nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos nixos-config=/etc/nixos/configuration.nix /nix/var/nix/profiles/per-user/root/channels
```
...and after logging out and back in:
```
ak@sino ~> echo $NIX_PATH
           
/home/ak/.nix-defexpr/channels nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos nixos-config=/etc/nixos/configuration.nix /nix/var/nix/profiles/per-user/root/channels
```

This is on NixOS 20.03.
