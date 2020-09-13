From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: module path example wrong
Date: Sun, 13 Sep 2020 21:28:27 +0000
Message-ID: <97821.c691728117@nixpkgs.nixlore.dev>
In-Reply-To: <97821@nixpkgs.nixlore.dev>
References: <97821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97821#issuecomment-691728117
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on here.  The option declaration at https://github.com/NixOS/nixpkgs-channels/blob/nixos-unstable/nixos/modules/services/backup/restic.nix#L95 does not contain a comma in its ``example``, and when I run `man configuration.nix` locally I don't have a comma in the example value either.

I wonder if this is a bug in the way that https://search.nixos.org renders its results?  The same issue is present in lots of other cases, for example:

* `boot.initrd.network.ssh.hostKeys`: https://search.nixos.org/options?show=boot.initrd.network.ssh.hostKeys&query=hostKeys&from=0&size=30&sort=alpha_asc&channel=unstable#disabled
* `hardware.printers.ensurePrinters.*.deviceUri`: https://search.nixos.org/options?show=hardware.printers.ensurePrinters.*.deviceUri&query=ensurePrinters&from=0&size=30&sort=alpha_asc&channel=unstable#disabled

... but interestingly, not `hardware.opengl.extraPackages`, whose example has a `with pkgs;` in front of it: https://search.nixos.org/options?show=hardware.opengl.extraPackages&query=opengl&from=0&size=30&sort=alpha_asc&channel=unstable#disabled
