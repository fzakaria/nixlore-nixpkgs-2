From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS broken on latest linux (>5.10)
Date: Mon, 13 Dec 2021 17:06:46 +0000
Message-ID: <150517.c992685533@nixpkgs.nixlore.dev>
In-Reply-To: <150517@nixpkgs.nixlore.dev>
References: <150517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150517#issuecomment-992685533
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill Just set
```nix
{
  nixpkgs.allowBroken = true;
}
```
or if you are scared of that for whatever reason use
```nix
{
  boot.kernelPackages = linuxPackages_latest.extend (final: prev: {
    zfs = prev.zfs.overrideAttrs (_: { meta.broken = false; });
  });
}
```
