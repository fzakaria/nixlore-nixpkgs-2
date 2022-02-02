From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Wed, 02 Feb 2022 10:06:11 +0000
Message-ID: <139075.c1027772745@nixpkgs.nixlore.dev>
In-Reply-To: <139075@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#issuecomment-1027772745
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `s/warning/error/` and validation introduced in this commit is causing errors now:

```
building '/nix/store/d2wav40xyk3d13fpbzc3dn1d5249zp1s-etc-registry.json.drv'...
building '/nix/store/41y6qwy8v3n08navcmkgk34m9rjwqpmb-nix.conf.drv'...
error: builder for '/nix/store/41y6qwy8v3n08navcmkgk34m9rjwqpmb-nix.conf.drv' failed with exit code 1;
       last 2 log lines:
       > Validating generated nix.conf
       > error: unknown experimental feature 'ca-references'
       For full logs, run 'nix log /nix/store/41y6qwy8v3n08navcmkgk34m9rjwqpmb-nix.conf.drv'.
error: 1 dependencies of derivation '/nix/store/kydaidpymdirx9yxyfhrnwbfdk2pykj6-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7snhkayxbb1rpmqbhs8fgjwsmkdsmlpy-nixos-system-host-22.05.20220130.efeefb2.drv' failed to build
```

The only way is to disable `nix.checkConfig`.
