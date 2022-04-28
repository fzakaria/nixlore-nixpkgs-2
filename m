From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/vmware-host: init at 16.2.3
Date: Thu, 28 Apr 2022 19:53:53 +0000
Message-ID: <169966.c1112598319@nixpkgs.nixlore.dev>
In-Reply-To: <169966@nixpkgs.nixlore.dev>
References: <169966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169966#issuecomment-1112598319
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding `virtualisation.vmware.host.enable = true;` to my configuration, I am getting the following issue on the test step (`nixos-rebuild test`) when restarting `vmware-networks.service`:
```console
> doas nixos-rebuild test --flake "path:.#" -p test
building the system configuration...
activating the configuration...
setting up /etc...
reloading user units for testing...
setting up tmpfiles
warning: the following units failed: vmware-networks.path

× vmware-networks.path - Monitor to Load-On-Demand the VMware Networks service
     Loaded: loaded (/etc/systemd/system/vmware-networks.path; enabled; vendor preset: enabled)
     Active: failed (Result: unit-start-limit-hit) since Thu 2022-04-28 14:08:35 CST; 74ms ago
   Triggers: ● vmware-networks.service

> doas journalctl -fu vmware-networks
Apr 28 14:08:35 eyjafjallajokull systemd[1]: Started Monitor to Load-On-Demand the VMware Networks service.
Apr 28 14:08:35 eyjafjallajokull systemd[1]: vmware-networks.path: Failed with result 'unit-start-limit-hit'.
warning: error(s) occurred while switching to the new configuration
Apr 28 13:46:06 eyjafjallajokull systemd[1]: Starting VMware Networks...
Apr 28 13:46:06 eyjafjallajokull modprobe[510265]: modprobe: FATAL: Module vmnet not found in directory /run/booted-system/kernel-modules/lib/modules/5.15.34
Apr 28 13:46:06 eyjafjallajokull systemd[1]: vmware-networks.service: Skipped due to 'exec-condition'.
Apr 28 13:46:06 eyjafjallajokull systemd[1]: Condition check resulted in VMware Networks being skipped.
Apr 28 13:46:06 eyjafjallajokull systemd[1]: vmware-networks.service: Skipped due to 'exec-condition'.
Apr 28 13:46:06 eyjafjallajokull systemd[1]: Started VMware Networks
```

~~Any ideas of what is going on here?~~

~~At least I got everything to build, so I hope this might be my last question :)~~

**UPDATE:** Never mind, after running `vmware`, I saw that I needed to reboot my system. After that, I was able to run VMWare Player successfully.

![image](https://user-images.githubusercontent.com/8378365/165840632-ed98caa2-4c6a-4e10-b6cc-39712a0df708.png)

My only complaint is this mandatory reboot even after a `nixos-rebuild test`. But for the rest, I can say it works as intended and I really hope this gets merged soon (because I would not need to dual boot anymore :D)
