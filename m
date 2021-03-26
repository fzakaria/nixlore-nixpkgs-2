From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlays do not work with pkgsCross
Date: Fri, 26 Mar 2021 21:35:15 +0000
Message-ID: <117726.c808521055@nixpkgs.nixlore.dev>
In-Reply-To: <117726@nixpkgs.nixlore.dev>
References: <117726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117726#issuecomment-808521055
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You found the correct solution:
```
# nix-instantiate -E 'with import <nixpkgs> { overlays = [ (import ./overlay.nix) ]; }; pkgsCross.aarch64-multiplatform.hello'
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/an8rfx207ymfmnzywjjx1hbzijand4ri-thing-2.10-aarch64-unknown-linux-gnu.drv
```
There is a second one:
```
# nix-instantiate -E 'with import <nixpkgs> { }; (pkgsCross.aarch64-multiplatform.extend (import ./overlay.nix)).hello'       
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/an8rfx207ymfmnzywjjx1hbzijand4ri-thing-2.10-aarch64-unknown-linux-gnu.drv
```
