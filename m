From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Thu, 17 Aug 2023 18:41:39 +0000
Message-ID: <235990.c1682784071@nixpkgs.nixlore.dev>
In-Reply-To: <235990@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#issuecomment-1682784071
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm on an `aarch64-darwin` machine [...]

That does indeed seem to be the issue!
```
nix build nixpkgs#legacyPackages.aarch64-darwin.pkgsStatic.hello
```
works just fine, while
```
nix build nixpkgs#legacyPackages.x86_64-darwin.pkgsStatic.hello
```
gives the error I wrote above. So for some reason it only works on arm macs and not on intel macs.
