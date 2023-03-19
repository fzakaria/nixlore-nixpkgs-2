From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyd: add keyd service and test
Date: Sun, 19 Mar 2023 20:49:11 +0000
Message-ID: <221321.c1475392776@nixpkgs.nixlore.dev>
In-Reply-To: <221321@nixpkgs.nixlore.dev>
References: <221321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221321#issuecomment-1475392776
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested with minimum hardening parameters. First I tried this:
``` nix
serviceConfig = {
  ExecStart = "${pkgs.keyd}/bin/keyd";
  Restart = "always";

  DynamicUser = true;
  SupplementaryGroups = with config.users.groups; [
    input.name
  ];
};
```
`uinput permission denied` -> add `uinput` to `SupplementaryGroups` and `hardware.uinput.enable = true;`
`faile to open /dev/input/event*. Permission denied` -> add `DeviceAllow = ["/dev/input rw"];` 
The error remains. I looked on the internet (and chatgpt:) how I can fix this, there is a `chmod` solution, but it looks unsound. I even tried add my user to input/uinput group, but it didn't help.
