From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build and cache cross-compile toolchains in cache.nixos.org
Date: Tue, 16 Feb 2021 08:02:55 +0000
Message-ID: <101814.c779659089@nixpkgs.nixlore.dev>
In-Reply-To: <101814@nixpkgs.nixlore.dev>
References: <101814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101814#issuecomment-779659089
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some other toolchains built by hydra, see https://hydra.nixos.org/jobset/nixpkgs/cross-trunk. The right place to add more packages to this jobset is by adding them to `pkgs/top-level/release-cross.nix`. As an example,

```ShellSession
$  nix build .#pkgsCross.sheevaplug.ed
```

fetches the cross-compiled `ed` immediately for me on `x86_64-darwin`.
