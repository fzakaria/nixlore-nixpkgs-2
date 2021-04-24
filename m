From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-20.09] steamPackages.steam: 1.0.0.69 -> 1.0.0.70
Date: Sat, 24 Apr 2021 17:50:01 +0000
Message-ID: <120554.c826128962@nixpkgs.nixlore.dev>
In-Reply-To: <120554@nixpkgs.nixlore.dev>
References: <120554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120554#issuecomment-826128962
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release still has an older version of glibc, you can't reference opengl/vulkan application in release from an unstable base. Glibc will error with `libc.so.6: version `GLIBC_2.32' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so`

EDIT: However, you may be able to do a `LD_PRELOAD` on the release glibc to have that load first'

for this commit, this should work:
```
LD_PRELOAD=/nix/store/ih6cc23vy7j07l8ry41i8f0sf3lv1bk5-glibc-2.31-74/lib/ ./result/bin/steam
```
