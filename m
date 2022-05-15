From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce4-dev-tools: add hook properly
Date: Sun, 15 May 2022 21:30:13 +0000
Message-ID: <173065.c1127042501@nixpkgs.nixlore.dev>
In-Reply-To: <173065@nixpkgs.nixlore.dev>
References: <173065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173065#issuecomment-1127042501
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to understand the need for this PR:

[`xfce4-dev-tools`](https://gitlab.xfce.org/xfce/xfce4-dev-tools) is a set of autoconf macros and scripts to augment app build systems. Generally it is used as a build time dependence. Therefore the `xdtEnvHook` setup hook, which  just sets the environment variable `ACLOCAL_PATH` (to take into account the macros provided by the package), is needed only at build time and should be set with `addEnvHooks "$hostOffset"`.

Is that right?
