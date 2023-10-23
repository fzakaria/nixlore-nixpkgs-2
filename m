From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Mon, 23 Oct 2023 17:35:40 +0000
Message-ID: <260068.c1775689608@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1775689608
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a setup hook, which means it goes in `nativeBuildInputs`, so `stdenv.targetPlatform` actually refers to the `hostPlatform` of the package in which the hook appears.
> 
> @Artturin: the dreaded "hooks are not spliced" problem has struck again.

That's only a issue inside the python set with its own hooks

```
pkgsCross.aarch64-multiplatform.__splicedPackages.rustPlatform.cargoSetupHook ? __spliced
true
```
