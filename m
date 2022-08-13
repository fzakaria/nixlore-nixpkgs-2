From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2: retain libSDL2main.a
Date: Sat, 13 Aug 2022 23:42:24 +0000
Message-ID: <149601.c1214247198@nixpkgs.nixlore.dev>
In-Reply-To: <149601@nixpkgs.nixlore.dev>
References: <149601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149601#issuecomment-1214247198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all the package in nixpkgs is only named SDL2, not libSDL2. Second the commit message does not follow the contributing guide. And third the this must target staging. Then the file only exists when withStatic is overriden to true and then the file is already in the out output. So closing as no longer being relevant. 

```$
command nix-build --expr "with import ./. {}; SDL2.override { withStatic = true; }" ; ls result/lib/libSDL2main.a
/nix/store/xzm2ys4cq0gd1xb254m451j1v7z6scxj-SDL2-2.0.22
 result/lib/libSDL2main.a
```
