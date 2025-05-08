From: "nothingnesses" <nothingnesses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwd needs restart after suspending
Date: Thu, 08 May 2025 23:12:24 +0000
Message-ID: <186274.c2864659086@nixpkgs.nixlore.dev>
In-Reply-To: <186274@nixpkgs.nixlore.dev>
References: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274#issuecomment-2864659086
X-GitHub-Login: nothingnesses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xaverdh

```
$ uname -a
Linux framework-16 6.6.89 #1-NixOS SMP PREEMPT_DYNAMIC Fri May  2 05:51:05 UTC 2025 x86_64 GNU/Linux
$ nix eval "/etc/nixos#nixosConfigurations.framework-16._module.specialArgs.inputs.nixpkgs.rev"
"1d3aeb5a193b9ff13f63f4d9cc169fb88129f860"
$ nix eval "/etc/nixos#nixosConfigurations.framework-16.pkgs.iwd.version"
"3.0"
```

Also happens when I use `boot.kernelPackages = pkgs.linuxPackages_latest`:

```
$ uname -a
Linux framework-16 6.14.5 #1-NixOS SMP PREEMPT_DYNAMIC Fri May  2 06:02:16 UTC 2025 x86_64 GNU/Linux
```

Aside from not automatically connecting on resume post-suspend, the Wi-Fi also doesn't automatically connect on boot with either kernel version.
