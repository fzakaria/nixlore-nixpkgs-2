From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Wed, 15 Dec 2021 08:56:21 +0000
Message-ID: <150580.c994520298@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#issuecomment-994520298
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rien Also it's already possible to do what you request:
```nix
{
  boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.zfs.unsafeDisableVersionCheck = (pkgs.linuxPackages_latest.kernel.version == "5.15.7");
}
```
