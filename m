From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: extend compile flag "--enable-lto=cross" with parameter "full"
Date: Sun, 13 Dec 2026 19:31:44 +0000
Message-ID: <366901.c7678884662@nixpkgs.nixlore.dev>
In-Reply-To: <366901@nixpkgs.nixlore.dev>
References: <366901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366901#issuecomment-7678884662
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone re-tested `--enable-lto=cross,thin` on current LLVM/Rust/GCC, or considered limiting `cross,full` to `x86_64`?

Right now `pkgs/build-support/build-mozilla-mach/default.nix` still passes `--enable-lto=cross,full` on all 64-bit targets, including `aarch64-linux`. Upstream `build/moz.configure/lto-pgo.configure` only defaults to `full` on `x86_64` Linux/Windows PGO builds and keeps `aarch64-linux` on `thin` because of compile-time cost.

On Hydra, `firefox-unwrapped` (~8h) and `firefox-esr-unwrapped` (~7h) overlap with `chromium` (~14.8h) on the single `aarch64` `big-parallel` builder (`hopeful-rivest`), which directly extends the `nixos-unstable` `tested` critical path. Since #332540 (Mozilla bug 1937456) appeared toolchain-sensitive and was only reproduced on `x86_64`, it would be useful to know if mic/voice calls (Discord/Teams) still crash under `cross,thin` today—especially on `aarch64-linux`.
