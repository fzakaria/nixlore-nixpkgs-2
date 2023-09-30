From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.mpack: 1.0.9 -> 1.0.10
Date: Sat, 30 Sep 2023 18:57:51 +0000
Message-ID: <245644.r1651737378@nixpkgs.nixlore.dev>
In-Reply-To: <245644@nixpkgs.nixlore.dev>
References: <245644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245644#pullrequestreview-1651737378
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the failure on 9ae5c2de7fc82170d65296041b2f4822e5ec8459. Am I bungling the override?

```
nix-build --pure --no-out-link -E 'with import ./. {}; (lua.override { inherit (llvmPackages_16) stdenv; callPackage = newScope { inherit (llvmPackages_16) stdenv; }; }).pkgs.mpack'
```
