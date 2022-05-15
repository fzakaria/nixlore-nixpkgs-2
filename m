From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce4-dev-tools: add hook properly
Date: Sun, 15 May 2022 23:59:25 +0000
Message-ID: <173065.c1127091133@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065#issuecomment-1127091133
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to understand the need for this PR:
> 
> [`xfce4-dev-tools`](https://gitlab.xfce.org/xfce/xfce4-dev-tools) is a set of autoconf macros and scripts to augment app build systems. Generally it is used as a build time dependence. Therefore the `xdtEnvHook` setup hook, which just sets the environment variable `ACLOCAL_PATH` (to take into account the macros provided by the package), is needed only at build time and should be set with `addEnvHooks "$hostOffset"`.
> 
> Is that right?

AFAIU we use `hostOffset` because we want to add `share/aclocal` from buildInputs to `ACLOCAL_PATH`

(i just asked ericson on matrix if what i said is correct)

a example
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/automake/setup-hook.sh

a commit which removed `envHooks+=`'s from nixpkgs (see also the linked PR)
https://github.com/NixOS/nixpkgs/commit/046f091e0d9853a81ce4d484a75cfa1b5fc9347d
