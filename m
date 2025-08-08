From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Fri, 08 Aug 2025 05:03:46 +0000
Message-ID: <177129.c3166587020@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-3166587020
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just hit this. The nixpkgs clang derivation already patches the source to switch from `lgcc_s` to `lgcc_eh` when `stdenv.hostPlatform.isMusl` is true. I'm not sure why it's looking at `hostPlatform` instead of `targetPlatform` though.

According to https://github.com/NixOS/nixpkgs/pull/35195 which introduced the code, it was to fix native compilation. Although I'm not sure where this actually helps, as `pkgsStatic` is cross (and I don't think a native static package set is bootstrapped), while the dynamically linked `pkgsMusl` (which is native) does seem to have `libgcc_s.so`.
