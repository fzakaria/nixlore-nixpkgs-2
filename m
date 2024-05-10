From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 10 May 2024 20:58:34 +0000
Message-ID: <260754.c2105263360@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2105263360
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to report back that @nvmd suggestion of https://github.com/tstat/raspberry-pi-nix so far has the simplest works-out-of-the-box experience i've seen so far; just use the example there. It seems to package the official firmware and kernels for Pi 5 and works without u-boot, as well as soon with u-boot https://github.com/tstat/raspberry-pi-nix/issues/13.

However, it can't be cross-compiled (yet), but setting up the Pi as a remote native builder is easier than i thought:
1. Install the Nix package manager on Pi 5 Debian OS the normal way with `sh <(curl -L https://nixos.org/nix/install) --daemon`.
2. setup a `ssh` connection from your local machine to the Pi, especially adding `SetEnv PATH=/nix/var/nix/profiles/default/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin` to the Pi's `/etc/ssh/sshd_config` file.
3. add the remote Pi as a `nix.buildMachines` entry to your local machine and use connection protocol `ssh-ng`(!).

I've simplified the guide on https://wiki.nixos.org/wiki/Distributed_build a bit on the details for that.

fyi: The whole build for a final, pre-configured NixOS sd card image takes ~3h on the Pi 5 8GB. You can then `dd` that image onto an SD card or NVMe and boot.
