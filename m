From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Tue, 19 Apr 2022 03:06:16 +0000
Message-ID: <161788.c1101946647@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101946647
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed packages show up as warnings, see: [main.py](https://github.com/NixOS/calamares-nixos-extensions/blob/e89d25b5ff58bccfe05c67f7d01ee6d2f62a95b9/modules/nixos/main.py#L553).

Only issue I'm having so far is that in regular user mode, calamares fails to detect other partitions when checking for the storage requirements, seems that libparted's [ped_device_probe_all()](https://github.com/calamares/calamares/blob/c8185affb90fd1d747c6ac870bf67e8414debf47/src/modules/welcome/checker/partman_devices.c#L112) isn't showing all of the partitions
