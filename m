From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Texinfo failing to download on staging
Date: Sat, 25 Sep 2021 21:56:22 +0000
Message-ID: <139470.c927187771@nixpkgs.nixlore.dev>
In-Reply-To: <139470@nixpkgs.nixlore.dev>
References: <139470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139470#issuecomment-927187771
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch works locally here:

```
$ nix-prefetch-url https://ftpmirror.gnu.org/texinfo/texinfo-6.8.tar.xz
path is '/nix/store/ycj1q918l6852kndr75rlwmw43k5ybys-texinfo-6.8.tar.xz'
1i7yb7mrp3inz25zbzv2pllr4y7d58v818f1as7iz8mw53nm7dw
```

I wonder if it's related to `nix-daemon`'s bug in fetching new tarballs:
- https://github.com/NixOS/nix/issues/5089
- https://github.com/NixOS/nixpkgs/pull/137197

Tl;DR is: `nix-daemon` sometimes does not initialize glibc's NSS before entering chroot and fails to do it afterwards. https://github.com/NixOS/nixpkgs/pull/137197 will fix it but will also require builder update.
