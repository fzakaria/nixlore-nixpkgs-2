From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add persistent and randomizeDelaySec options
Date: Sun, 03 Jan 2021 15:13:39 +0000
Message-ID: <107959.c753631962@nixpkgs.nixlore.dev>
In-Reply-To: <107959@nixpkgs.nixlore.dev>
References: <107959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107959#issuecomment-753631962
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to give a try and test the PR to make sure everything is alright. My `/etc/nixos/configuration.nix`:

```nix
{
  # Backport module from unstable.
  imports = [
    /home/thiagoko/Projects/nixpkgs/nixos/modules/services/misc/nix-gc.nix
  ];
  disabledModules = [ "services/misc/nix-gc.nix" ];
  # Enable NixOS auto-upgrade.
  system.autoUpgrade = {
    enable = true;
    dates = "daily";
  };
}
```

And this is the result:
```sh
❯ systemctl cat nix-gc.timer                      
# /nix/store/4y61sz2gg2h7cs1bky41qaphbz08q0z2-unit-nix-gc.timer/nix-gc.timer
[Unit]

[Timer]
OnCalendar=weekly
Persistent=true
RandomizedDelaySec=0


~
❯ systemctl cat nix-gc.service
# /nix/store/4fhwmqacnq0vgx6x55j95jlyp5lh1ip4-unit-nix-gc.service/nix-gc.service
[Unit]
Description=Nix Garbage Collector

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/a2px4kdz1jm03f8ifr1pzir0csfmyrlv-glibc-locales-2.31/lib/locale/locale-archive"
Environment="PATH=/nix/store/z1qvlavy35wanw5k54fvvfffws5bvigj-coreutils-8.31/bin:/nix/store/3fvzxz59gacagpwyzpfdiinc1yv46hw1-findutils-4>
Environment="TZDIR=/nix/store/w1g27pgslf28nh1py1szj7lk4xksdhqq-tzdata-2020c/share/zoneinfo"



ExecStart=/nix/store/9gvh04r9wsw0hhi2l1r2vzfs9pvg9a4b-unit-script-nix-gc-start/bin/nix-gc-start 
```
So, :100: .
