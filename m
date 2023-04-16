From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME shell 44 crashes if GNOME boxes from Nix shell installs Debian 11 x86_64 (netinst)
Date: Sun, 16 Apr 2023 15:11:05 +0000
Message-ID: <226355.c1510409482@nixpkgs.nixlore.dev>
In-Reply-To: <226355@nixpkgs.nixlore.dev>
References: <226355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226355#issuecomment-1510409482
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have any extensions installed?

Could you try running the `gdb` command inside the following shell (to get the debug symbols).

```nix
nix develop --impure --expr 'let pkgs = import (builtins.getFlake "github:NixOS/nixpkgs/29176972b4be60f7d3eb3101f696c99f2e6ada57") {}; in pkgs.mkShell { env.NIX_DEBUG_INFO_DIRS = pkgs.lib.makeSearchPathOutput "debug" "lib/debug" (with pkgs; [gnome.gnome-shell glib gnome.mutter gnome.gnome-session]); }'
```

It is somewhat expected that compositor/session crashing will cause a chain reaction of crashes. It is weird that `gnome-session` would be the originator, though. I would sooner expect the JS ERROR to cause a non-crashing termination to start the chain reaction
