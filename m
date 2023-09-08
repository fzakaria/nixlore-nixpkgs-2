From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Fri, 08 Sep 2023 20:26:14 +0000
Message-ID: <249388.c1712185130@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1712185130
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partly for my own documentation...

After reading a few threads, with a little more tinkering on my UEFI Pi4, I found:

- I **cannot** reboot with the RPi kernel, even with docker and/or [bluetooth disabled](https://forum.manjaro.org/t/new-raspberry-pi-kernels-related-packages/4721/970?page=49)
- I **can** reboot with the stock kernel (latest ZFS compatible)
- Setting `8250.nr_uarts=1` ([source](https://github.com/pftf/RPi4/issues/182)) allows a reboot even with the RPi kernel and with bluetooth enabled; I still have a docker container that is hanging, but that's a separate issue. As long as I disable that container, `8250.nr_uarts=1` allows me to reboot successfully.
