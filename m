From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Wed, 12 Jan 2022 12:35:37 +0000
Message-ID: <154751.c1011001725@nixpkgs.nixlore.dev>
In-Reply-To: <154751@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#issuecomment-1011001725
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use gnome-power-manager as an example, it won't cross build without this pr applied:
```
gnome-power-manager> /nix/store/5h3ziqff9fkn0jvqmvl3bssfd5l0dg5n-glib-riscv64-unknown-linux-gnu-2.70.2-dev/bin/glib-compile-resources: line 1: syntax error: unexpected "("
```
And it is obvious that glib from hostPlatform instead of buildPlatform was used, despite that it is in nativeBuildInputs.
With this pr and https://github.com/NixOS/nixpkgs/pull/148618, https://github.com/NixOS/nixpkgs/pull/151184 and https://github.com/NickCao/nixpkgs/commit/01192ffe356441226efccb4df866553358f1ba96 applied, it can be successfully crossed from x86_64-linux to riscv64-linux, the same applies to other packages in the gnome package set.
