From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Fri, 16 Jun 2023 07:36:51 +0000
Message-ID: <237873.c1594249756@nixpkgs.nixlore.dev>
In-Reply-To: <237873@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#issuecomment-1594249756
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. This is a convoluted mess:

```
boot.kernelPackages = lib.mkDefault (pkgs.zfs.override {
  removeLinuxDRM = pkgs.hostPlatform.isAarch64;
}).latestCompatibleLinuxPackages;

boot.zfs.removeLinuxDRM = true;
```

If you have a better idea... I don't have one. There is too many dependencies between the nixos module system, kernel packages and zfs.
