From: "caldwell" <caldwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegraf: unable to run any inputs that `use_sudo = true`
Date: Sun, 26 Nov 2023 19:04:55 +0000
Message-ID: <216702.c1826870313@nixpkgs.nixlore.dev>
In-Reply-To: <216702@nixpkgs.nixlore.dev>
References: <216702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216702#issuecomment-1826870313
X-GitHub-Login: caldwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the "smart" plugin for telegraf working with sudo enabled in nixos with the following extra stuff:

```nix
  systemd.services.telegraf.path = with pkgs; [
    smartmontools "/run/wrappers"
  ];
  security.sudo.configFile = ''
    telegraf ALL=(root:root) NOPASSWD: ${pkgs.smartmontools}/bin/smartctl
  '';
```

I kinda don't like the `"/run/wrappers"` hardcoded like that, but I couldn't find a definition/library function that would return that. Also it appears that the systemd path automatically adds `/bin` and `/sbin` to the listed paths.
