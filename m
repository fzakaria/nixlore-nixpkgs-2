From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Waf: refactor
Date: Sat, 02 Sep 2023 17:41:09 +0000
Message-ID: <249251.c1703897590@nixpkgs.nixlore.dev>
In-Reply-To: <249251@nixpkgs.nixlore.dev>
References: <249251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249251#issuecomment-1703897590
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waf.hook breaks cross-compilation

before
```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.wafHook ? __spliced
true
```
after
```
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.waf.hook ? __spliced
false
```

the hook will be from `pkgsHostTarget` not `pkgsBuildHost` even when it's in `nativeBuildInputs`

https://github.com/NixOS/nixpkgs/issues/211340
