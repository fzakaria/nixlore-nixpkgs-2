From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Fri, 16 Jun 2023 09:08:32 +0000
Message-ID: <237873.c1594368616@nixpkgs.nixlore.dev>
In-Reply-To: <237873@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#issuecomment-1594368616
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to test this PR with the following config, which I think is fairly standard.
> 
> ```
> boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;
> boot.zfs.removeLinuxDRM = true;
> ```
> 
> This still results in using 6.1, but also attempts to apply the patch which of course fails. This PR overrides the zfs package with `removeLinuxDRM` before it is passed to `extraModulePackages`, but this has no effect on the value of `boot.zfs.package` or `pkgs.zfs`, which are normally used to choose the proper kernel packages.

I made this more explicit in the option description. Please have a look.
