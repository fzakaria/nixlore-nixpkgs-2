From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squeekboard: 1.17 -> 1.20
Date: Sat, 22 Oct 2022 23:15:24 +0000
Message-ID: <184813.c1287943256@nixpkgs.nixlore.dev>
In-Reply-To: <184813@nixpkgs.nixlore.dev>
References: <184813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184813#issuecomment-1287943256
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `sha256` of the `cargoDeps` field appears to be changing every so often.

This is because the original `Cargo.lock` is generated from `Cargo.deps`, not `Cargo.deps.newer`, so it gets regenerated each run. This could be solved by upgrading to [v1.20.0](https://gitlab.gnome.org/World/Phosh/squeekboard/-/tags/v1.20.0), which includes a [`Cargo.lock.newer`](https://gitlab.gnome.org/World/Phosh/squeekboard/-/blob/v1.20.0/Cargo.lock.newer) file.
