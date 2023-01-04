From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Wed, 04 Jan 2023 17:24:26 +0000
Message-ID: <208412.c1371211147@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1371211147
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I got a PoC:
- [ ] : Full branch to get `libgcc_s.so` rebuilt using one extra `gcc` step: https://github.com/NixOS/nixpkgs/pull/209063

The branch contains these non-controversial changes we could merge either as part of PoC or separately:
- [x] : Remove `libstdc++` from default paths in `bootstrapTools`: https://github.com/NixOS/nixpkgs/pull/209054
- [x] : Copy `libgcc_s.so.1` from `.lib` locations if we copy it not from `bootstrapTools` source: https://github.com/NixOS/nixpkgs/pull/209055
- [x] Add a cross-like symlink to `gcc.lib` for clang's discovery : https://github.com/NixOS/nixpkgs/pull/209153
- [x] Add a fake `--sysroot=` parameter to `cc-wrapper` to allow `glibc` switching: https://github.com/NixOS/nixpkgs/pull/210004

Please give it a go.
