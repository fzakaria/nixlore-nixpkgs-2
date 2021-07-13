From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.1.16 -> 1.1.17
Date: Tue, 13 Jul 2021 21:24:53 +0000
Message-ID: <130051.c879413549@nixpkgs.nixlore.dev>
In-Reply-To: <130051@nixpkgs.nixlore.dev>
References: <130051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130051#issuecomment-879413549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What breakage? There was no breakage mentioned.

darwin is not being build by ofborg because some dependency does not support it.

The other two points are nits.

---


```
Package ‘fuse-3.10.4’ in /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/macofborg1/pkgs/os-specific/linux/fuse/common.nix:86 is not supported on ‘x86_64-darwin’, refusing to evaluate.
a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
   for a single invocation of the nix tools.
     $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1
b) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.
c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```

getting fuse to work on darwin is not trivial and I don't expect it from you to fix that.
