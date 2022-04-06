From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: fix build on x86_64-linux
Date: Wed, 06 Apr 2022 01:25:01 +0000
Message-ID: <167254.c1089622672@nixpkgs.nixlore.dev>
In-Reply-To: <167254@nixpkgs.nixlore.dev>
References: <167254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167254#issuecomment-1089622672
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the x86_64 build problem? The x86_64 build was cached on cache.nixos.org in the previous commit.

I believe this change introduced a regression. `bin/.mosh-wrapped` now has an unpatched shebang line (`#!/usr/bin/env perl`). So it relies implicitly on the `perl` from your PATH and it longer works in a pure nix-shell. For example, this command now fails: `nix-shell --pure -p mosh -I nixpkgs=. --run mosh`.

`perl` is not needed in `nativeBuildInputs`. It's a runtime dependency and should be in `buildInputs` instead.
