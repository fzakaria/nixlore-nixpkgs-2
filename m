From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: run parallel build for 'make' commands
Date: Mon, 09 Jan 2023 09:06:46 +0000
Message-ID: <209659.c1375298860@nixpkgs.nixlore.dev>
In-Reply-To: <209659@nixpkgs.nixlore.dev>
References: <209659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209659#issuecomment-1375298860
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU `enableParallelBuilding = true;` has no effect on manually called `make` calls. Setting it makes no difference for me.

From what I see when I watch interactive `newsboat` already builds and tests rust code in parallel.

- `cargo build` is a `cargo`'s default.
- `cargo check` is a `nixpkgs` default (unless opted out): https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/hooks/cargo-check-hook.sh#L13
