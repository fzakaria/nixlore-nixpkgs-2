From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure nixos on other Linux distro
Date: Thu, 21 Jan 2021 06:41:18 +0000
Message-ID: <110105.c764418550@nixpkgs.nixlore.dev>
In-Reply-To: <110105@nixpkgs.nixlore.dev>
References: <110105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110105#issuecomment-764418550
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hmenke It' not about managing `/etc` or processes, but staging nixos's operations. For example, here is a configuration
```nix
{ config, pkgs, ... }: {
  services.sshd.enable = true;
}
```
nixos will install `openssh` and register `sshd` to enable and start via systemd, this is exactly what I want, neither more nor less.

However, even for the simple configuration above, nixos will run some boot stage __implicitly__ to provide a fundamental Linux, such as to manipulate `passwd` `fstab` `resolv.conf` `ssl/certs`, which are necessary for pure NixOS in bootstrap. But if we are already running on an impure Linux, those bootstrap stages are redundant and even harmful as they may likely damage to the base Linux.

So here we propose, to add an option to skip those bootstrap stages, let nixos could run on an already bootstraped and prepared Linux, like a bare container.
