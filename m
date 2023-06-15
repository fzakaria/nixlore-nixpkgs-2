From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Thu, 15 Jun 2023 22:31:09 +0000
Message-ID: <237873.r1482476775@nixpkgs.nixlore.dev>
In-Reply-To: <237873@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#pullrequestreview-1482476775
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried to test this PR with the following config, which I think is fairly standard.
```
boot.kernelPackages = config.boot.zfs.package.latestCompatibleLinuxPackages;
boot.zfs.removeLinuxDRM = true;
```

This still results in using 6.1, but also attempts to apply the patch which of course fails. This PR overrides the zfs package with `removeLinuxDRM` before it is passed to `extraModulePackages`, but this has no effect on the value of `boot.zfs.package` or `pkgs.zfs`, which are normally used to choose the proper kernel packages.
