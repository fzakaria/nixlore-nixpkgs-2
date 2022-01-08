From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update greetd.nix
Date: Sat, 08 Jan 2022 14:14:53 +0000
Message-ID: <154005.c1008003211@nixpkgs.nixlore.dev>
In-Reply-To: <154005@nixpkgs.nixlore.dev>
References: <154005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154005#issuecomment-1008003211
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I use the following settings to keep SystemD and GreetD separate:

```nix
# SystemD can use TTY1 as log
systemd.services = {
  "autovt@tty1".enable = false;
  greetd.unitConfig = {
    After = [ "getty@tty1.service" ];
    Conflicts = [ "getty@tty1.service" ];
  };
};
boot.kernelParams = [ "console=tty1" ];

# Run GreetD on TTY2
services.greetd = {
  enable = true;
  vt = 2;
};
```
