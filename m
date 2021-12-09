From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option returns the wrong values.
Date: Thu, 09 Dec 2021 18:34:53 +0000
Message-ID: <149891.c990116959@nixpkgs.nixlore.dev>
In-Reply-To: <149891@nixpkgs.nixlore.dev>
References: <149891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149891#issuecomment-990116959
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-option uses either the 
```
NIXOS_CONFIG
    Path to the main NixOS configuration module. Defaults to /etc/nixos/configuration.nix.
```
env var to find the config 

or
```
-I path
    This option is passed to the underlying nix-instantiate invocation.
```
example `-I nixos-config=something.nix`

or the nixos-config in $NIX_PATH which is the default one thats set
```
/home/user/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
```
