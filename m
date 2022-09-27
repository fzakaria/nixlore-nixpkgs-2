From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg-server fails to start on 22.05: "no screens found"
Date: Tue, 27 Sep 2022 06:46:30 +0000
Message-ID: <177775.c1259057354@nixpkgs.nixlore.dev>
In-Reply-To: <177775@nixpkgs.nixlore.dev>
References: <177775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177775#issuecomment-1259057354
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone that face this issue after an OS "upgrade": Chances are you're using ZFS and the `config.boot.zfs.package.latestCompatibleLinuxPackages` variable to track the latest ZFS compatible Linux version. However, the version got downgraded recently from 5.18 back to 5.15 since 5.18 has reached the EOL and ZFS isn't officially compatible with 5.19 yet (see https://github.com/NixOS/nixpkgs/commit/3d952140f0847336e491d477249fd8edcdfc77bb).
For me the 5.15 Kernel in conjunction with the downgraded nvidia won't do it.

I guess the above mentioned work around of setting
```
boot.kernelPackages = pkgs.linuxPackages_5_18;
```
will still work, although you might be faced with some deprecation warnings. Haven't tried it yet though, will try when the workday is over and report back.

/EDIT Small update: Tried 5.18 but it won't work since 5.18 is actually removed from nixpkgs. Guess I'll have to wait for ZFS 5.19 compatibility or get rid of ZFS for the time being, missing overlay compatibility  with ZFS also gives a bad out of the box container experience, but I'm going off on a tangent here ... :)
