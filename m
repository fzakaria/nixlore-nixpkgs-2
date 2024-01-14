From: "nullman" <nullman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patching for SyncTERM pthread_yield build error
Date: Sun, 14 Jan 2024 22:08:29 +0000
Message-ID: <174749.c1891087288@nixpkgs.nixlore.dev>
In-Reply-To: <174749@nixpkgs.nixlore.dev>
References: <174749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174749#issuecomment-1891087288
X-GitHub-Login: nullman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I just use configuration.nix - how does one put these patches in and install SyncTERM into their NixOS config???

Hi @Paulie420. Here's my folder containing the three patched files from @aexoxea's above diffs:

https://github.com/nullman/config/tree/master/common/.nixos/pkgs/syncterm

Copy those files somewhere on your system, then update your configuration.nix with the code snip-it I posted above:

```
nixpkgs.overlays = [
  (final: prev: {
    syncterm = prev.callPackage /PATH/TO/CUSTOM/pkgs/syncterm {};
  })
];
```

My configuration.nix is below (search for "syncterm"), but it might just make things more complicated:

https://github.com/nullman/config/blob/master/custom/tank/.nixos-etc/configuration.nix
