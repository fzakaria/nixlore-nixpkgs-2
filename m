From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux: groundwork to enable LLVM/LTO builds
Date: Sun, 11 Jul 2021 08:48:26 +0000
Message-ID: <129806.c877764170@nixpkgs.nixlore.dev>
In-Reply-To: <129806@nixpkgs.nixlore.dev>
References: <129806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129806#issuecomment-877764170
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not yet, I'll create an account soon.
Ping me there when you do, same name as here.

I've pushed another commit that also allows you to enable arch-specific optimizations (e.g. `MZEN3 = y`). I have that booted and running fine.

https://github.com/lovesegfault/nix-config/commit/39c4696d347671f1eb2102f33a1d013a51171aec

One limitation is it doesn't "bubble up" the `-march=whatever` to the stdenv, so out-of-tree modules are not built with those optimizations. Should be relatively easy to fix this though.
