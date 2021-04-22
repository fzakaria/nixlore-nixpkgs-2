From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.doubles.all: reorganize
Date: Thu, 22 Apr 2021 14:07:39 +0000
Message-ID: <119833.c824873966@nixpkgs.nixlore.dev>
In-Reply-To: <119833@nixpkgs.nixlore.dev>
References: <119833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119833#issuecomment-824873966
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean when we do e.g.
```
darwin = filterDoubles predicates.isDarwin;
```
and then in https://github.com/NixOS/nixpkgs/blob/master/lib/tests/systems.nix do
```
testdarwin = mseteq darwin [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ];
```
we are testing `isDarwin` does what we expect, but if we write
```
darwin = [ "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ];
```
here we are no longer testing `isDarwin`.
