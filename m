From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shells-environment: Consider putting local bin paths last
Date: Sun, 30 Jan 2022 10:39:33 +0000
Message-ID: <157383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157383
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not really a bug, but a concern with the status quo.

`environment.localBinPath` and `homeBinPath` sets `export PATH="$HOME/.local/bin:$PATH"`, which can be used to override system binaries. (See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/shells-environment.nix#L209)
This seems like a footgun to me, and I guess someone with the proper permissions can put a harmful binary under `~/.local/bin/cd` and trick users into running it. (Although if they can inject a binary in your `~/.local/bin`, you certainly have other things to worry about)

### Steps To Reproduce
Steps to reproduce the behavior:

Set `enviornment.localBinPath` or `environment.homeBinPath` to `true`.

### Expected behavior
I think `export PATH="$PATH:$HOME/.local/bin"` makes more sense. Arch certainly seems to default to this, although idk about other distros.

For now, people can set `environment.variables.PATH = "$PATH:$HOME/.local/bin";`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157383
