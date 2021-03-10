From: "Hoverbear" <Hoverbear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable NVMe Multipath
Date: Wed, 10 Mar 2021 18:23:00 +0000
Message-ID: <115801.c795863270@nixpkgs.nixlore.dev>
In-Reply-To: <115801@nixpkgs.nixlore.dev>
References: <115801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115801#issuecomment-795863270
X-GitHub-Login: Hoverbear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this works for packages (built on x86_64 Nixos):

5.11:

```shell
$ nix build -f . linuxPackages_5_11.kernel -o kernel-5-11

$ modinfo kernel-5-11/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz
filename:       /home/ana/git/nixos/nixpkgs/kernel-5-11/lib/modules/5.11.5/kernel/drivers/nvme/host/nvme-core.ko.xz
version:        1.0
license:        GPL
srcversion:     E600FADE3DB7EEB876D4A44
depends:        t10-pi
retpoline:      Y
intree:         Y
name:           nvme_core
vermagic:       5.11.5 SMP mod_unload 
parm:           multipath:turn on native support for multiple controllers per subsystem (bool)
parm:           admin_timeout:timeout in seconds for admin commands (uint)
parm:           io_timeout:timeout in seconds for I/O (uint)
parm:           shutdown_timeout:timeout in seconds for controller shutdown (byte)
parm:           max_retries:max number of retries a command may have (byte)
parm:           default_ps_max_latency_us:max power saving latency for new devices; use PM QOS to change per device (ulong)
parm:           force_apst:allow APST for newly enumerated devices even if quirked off (bool)
parm:           streams:turn on support for Streams write directives (bool)
```

5.10:

```shell
$ nix build -f . linuxPackages_5_10.kernel -o kernel-5-10

$ modinfo kernel-5-10/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz
filename:       /home/ana/git/nixos/nixpkgs/kernel-5-10/lib/modules/5.10.21/kernel/drivers/nvme/host/nvme-core.ko.xz
version:        1.0
license:        GPL
srcversion:     908F75982125E2BC0E8FB31
depends:        t10-pi
retpoline:      Y
intree:         Y
name:           nvme_core
vermagic:       5.10.21 SMP mod_unload 
parm:           multipath:turn on native support for multiple controllers per subsystem (bool)
parm:           admin_timeout:timeout in seconds for admin commands (uint)
parm:           io_timeout:timeout in seconds for I/O (uint)
parm:           shutdown_timeout:timeout in seconds for controller shutdown (byte)
parm:           max_retries:max number of retries a command may have (byte)
parm:           default_ps_max_latency_us:max power saving latency for new devices; use PM QOS to change per device (ulong)
parm:           force_apst:allow APST for newly enumerated devices even if quirked off (bool)
parm:           streams:turn on support for Streams write directives (bool)
```

4..19 (first nixpkgs version after add):

```shell
$ nix build -f . linuxPackages_4_19.kernel -o kernel-4-19

$ modinfo kernel-4-19/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz
filename:       /home/ana/git/nixos/nixpkgs/kernel-4-19/lib/modules/4.19.179/kernel/drivers/nvme/host/nvme-core.ko.xz
version:        1.0
license:        GPL
srcversion:     2CF5ABC8105448FF431F262
depends:        
retpoline:      Y
intree:         Y
name:           nvme_core
vermagic:       4.19.179 SMP mod_unload 
parm:           multipath:turn on native support for multiple controllers per subsystem (bool)
parm:           admin_timeout:timeout in seconds for admin commands (uint)
parm:           io_timeout:timeout in seconds for I/O (uint)
parm:           shutdown_timeout:timeout in seconds for controller shutdown (byte)
parm:           max_retries:max number of retries a command may have (byte)
parm:           default_ps_max_latency_us:max power saving latency for new devices; use PM QOS to change per device (ulong)
parm:           force_apst:allow APST for newly enumerated devices even if quirked off (bool)
parm:           streams:turn on support for Streams write directives (bool)
```

4.14 (version before addition):

```shell
$ nix build -f . linuxPackages_4_14.kernel -o kernel-4-14

$ modinfo kernel-4-14/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz
filename:       /home/ana/git/nixos/nixpkgs/kernel-4-14/lib/modules/4.14.224/kernel/drivers/nvme/host/nvme-core.ko.xz
version:        1.0
license:        GPL
srcversion:     B9C1DC6DEAD953D328BCB12
depends:        
retpoline:      Y
intree:         Y
name:           nvme_core
vermagic:       4.14.224 SMP mod_unload 
parm:           admin_timeout:timeout in seconds for admin commands (byte)
parm:           io_timeout:timeout in seconds for I/O (byte)
parm:           shutdown_timeout:timeout in seconds for controller shutdown (byte)
parm:           max_retries:max number of retries a command may have (byte)
parm:           nvme_char_major:int
parm:           default_ps_max_latency_us:max power saving latency for new devices; use PM QOS to change per device (ulong)
parm:           force_apst:allow APST for newly enumerated devices even if quirked off (bool)
parm:           streams:turn on support for Streams write directives (bool)
```

4.9 (Pre-addition):

```shell
$ nix build -f . linuxPackages_4_9.kernel -o kernel-4-9

$ modinfo kernel-4-9/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz
filename:       /home/ana/git/nixos/nixpkgs/kernel-4-9/lib/modules/4.9.260/kernel/drivers/nvme/host/nvme-core.ko.xz
version:        1.0
license:        GPL
srcversion:     82C5BEB702CC81D778968F1
depends:        
retpoline:      Y
intree:         Y
vermagic:       4.9.260 SMP mod_unload 
parm:           admin_timeout:timeout in seconds for admin commands (byte)
parm:           io_timeout:timeout in seconds for I/O (byte)
parm:           shutdown_timeout:timeout in seconds for controller shutdown (byte)
parm:           max_retries:max number of retries a command may have (uint)
parm:           nvme_char_major:int
```

4.4 (pre-addition):

```shell
$ nix build -f . linuxPackages_4_4.kernel -o kernel-4-4

$ modinfo kernel-4-4/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz
modinfo: ERROR: Module kernel-4-4/lib/modules/*/kernel/drivers/nvme/host/nvme-core.ko.xz not found.
```
