From: "quapka" <quapka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newlib fails to cross-compile for arm-embedded
Date: Thu, 16 Mar 2023 19:21:20 +0000
Message-ID: <188817.c1472614403@nixpkgs.nixlore.dev>
In-Reply-To: <188817@nixpkgs.nixlore.dev>
References: <188817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188817#issuecomment-1472614403
X-GitHub-Login: quapka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue and was told (on NixOS Matrix) to either omit `.buildPackages` or use `.__splicedPackages`.

```bash
$ nix build nixpkgs#pkgsCross.arm-embedded.__splicedPackages.newlib
$ nix build nixpkgs#pkgsCross.arm-embedded.newlib
```

Both of the above commands finish successfully on 22.11.
