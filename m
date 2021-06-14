From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling Nix to aarch64-darwin fails with infinite recursion
Date: Mon, 14 Jun 2021 14:32:21 +0000
Message-ID: <126829.c860733225@nixpkgs.nixlore.dev>
In-Reply-To: <126829@nixpkgs.nixlore.dev>
References: <126829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126829#issuecomment-860733225
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem like the usage of `callPackage` is what triggers the problem, i. e. this is a even more focused reproducer: 

```nix
pkgsCross.aarch64-darwin.buildPackages.callPackage ({ openssl }: openssl) { }
```
