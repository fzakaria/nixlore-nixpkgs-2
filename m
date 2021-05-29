From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.35.2 -> 3.35.5
Date: Sat, 29 May 2021 05:33:14 +0000
Message-ID: <124242.r671716890@nixpkgs.nixlore.dev>
In-Reply-To: <124242@nixpkgs.nixlore.dev>
References: <124242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124242#pullrequestreview-671716890
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like aarch64 needs:
```
  preConfigure = ''
    patchShebangs configure
  '';
```
error:
```
       > /nix/store/dd81vnld4hfcn7s7i5l4502301ghip6g-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
       For full logs, run 'nix log /nix/store/172ysb0054sfh9gc039wp45fd0gbrszl-sqlite-3.35.5.drv'.
```
