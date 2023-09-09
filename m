From: "tomgray" <tomgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: moved to linux-kernels.nix
Date: Sat, 09 Sep 2023 18:18:50 +0000
Message-ID: <232136.c1712570752@nixpkgs.nixlore.dev>
In-Reply-To: <232136@nixpkgs.nixlore.dev>
References: <232136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232136#issuecomment-1712570752
X-GitHub-Login: tomgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've temporarily worked around this with:

```
boot.extraModulePackages = [ (pkgs.gasket.override { kernel = config.boot.kernelPackages.kernel; }) ];
```

It overrides the kernel used in the gasket derivation with the current system's kernel.
