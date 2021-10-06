From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add list of supported systems
Date: Wed, 06 Oct 2021 07:30:22 +0000
Message-ID: <140428.c935652203@nixpkgs.nixlore.dev>
In-Reply-To: <140428@nixpkgs.nixlore.dev>
References: <140428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140428#issuecomment-935652203
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe that's perfectly intended but this PR wipes `aarch64-darwin` from the `legacyPackages` attribute:

```ShellSession
# nix flake show github:nixos/nixpkgs/master
github:nixos/nixpkgs/66b6bd0072143f955ab983222b54a8cc626f1651
├───checks
│   └───x86_64-linux
│       └───tarball: derivation 'nixpkgs-tarball-21.11pre20211006.66b6bd0'
├───htmlDocs: unknown
├───legacyPackages
warning: │   ├───aarch64-linux: omitted (use '--legacy' to show)
warning: │   ├───armv6l-linux: omitted (use '--legacy' to show)
warning: │   ├───armv7l-linux: omitted (use '--legacy' to show)
warning: │   ├───i686-linux: omitted (use '--legacy' to show)
warning: │   ├───mipsel-linux: omitted (use '--legacy' to show)
warning: │   ├───x86_64-darwin: omitted (use '--legacy' to show)
warning: │   └───x86_64-linux: omitted (use '--legacy' to show)
├───lib: unknown
└───nixosModules
    └───notDetected: NixOS module
```
