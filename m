From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble running waydroid
Date: Fri, 03 Dec 2021 22:24:33 +0000
Message-ID: <147596.c985883436@nixpkgs.nixlore.dev>
In-Reply-To: <147596@nixpkgs.nixlore.dev>
References: <147596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147596#issuecomment-985883436
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone sees `Failed to add service waydroidhardware:` in the output of `waydroid container start`, it's likely due to a bad/missing `/etc/gbinder.d/waydroid.conf`. As a solution you can set `virtualisation.waydroid.enable = true;`

If Waydroid complains about `/dev/binder` missing, it's likely due to bad modprobe paramters, it can be fixed by setting: `boot.kernelModules = [ "binder_linux" ];  boot.kernelPackages = pkgs.linuxPackages_xanmod;` until #145768 gets into nixos-unstable.

If `waydroid show-full-ui` does not display anything, it might be due to a GPU problem, in that case you could enable software rendering: https://wiki.archlinux.org/title/Waydroid#GPU_Requirements.
