From: "RobinBoers" <RobinBoers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Mon, 14 Aug 2023 07:12:01 +0000
Message-ID: <246509.c1676795919@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1676795919
X-GitHub-Login: RobinBoers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is anyone running into this issue when running their entire system and VSCode from `nixos-unstable`?

Yes exactly the same problem on NixOS unstable, but I also had the problem on 23.05. I installed VSCode (v1.81.0) via home-manager like this:

```nix
{ config, pkgs, lib, ... }:

let
  system = builtins.currentSystem;
  extensions = (import (builtins.fetchGit {
    url = "https://github.com/nix-community/nix-vscode-extensions";
    ref = "refs/heads/master";
    rev = "1c6da5a92510184f159dc8e73eb340331166134d";
  })).extensions.${system};
in {
  home.packages = with pkgs; [
    (vscode-with-extensions.override {
      vscodeExtensions = with extensions.vscode-marketplace; [
        ...
      ];
    })
  ];
}
```

Edit:
I get these errors as well:

```text
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
```
