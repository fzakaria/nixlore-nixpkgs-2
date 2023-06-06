From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.shellAliases: document default
Date: Tue, 06 Jun 2023 07:07:32 +0000
Message-ID: <235865.c1578046636@nixpkgs.nixlore.dev>
In-Reply-To: <235865@nixpkgs.nixlore.dev>
References: <235865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235865#issuecomment-1578046636
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The defaults appear to be set here:

https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/config/shells-environment.nix#L176

```nix
    environment.shellAliases = mapAttrs (name: mkDefault) {
      ls = "ls --color=tty";
      ll = "ls -l";
      l  = "ls -alh";
    };
```

...just not in a way that shows in the documentation.

My intention of this patch was to document the existing behavior, which _does_ produce aliases by default, at least in zsh.

These aliases appeared in my shell environment when I added `programs.zsh.enable` which I did because the 23.05 upgrade required it.

They are added to /etc/zshrc because `programs.zsh.shellAliases` defaults to `environment.ShellAliases`, which defaults to the three aliases that I'm trying to add to the docs.
