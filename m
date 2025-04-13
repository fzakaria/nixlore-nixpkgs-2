From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPlatform.buildRustPackage: packages that support cross compilation fail to build on platforms that are cross compilation targets
Date: Sun, 13 Apr 2025 03:13:13 +0000
Message-ID: <145726.c2799568568@nixpkgs.nixlore.dev>
In-Reply-To: <145726@nixpkgs.nixlore.dev>
References: <145726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145726#issuecomment-2799568568
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not generally fixable in Nixpkgs. Packages that "support cross compilation" this way cannot work across distributions, because different distros ship cross toolchains under different names. For example:

- Nixpkgs: `{arch}-unknown-linux-gnu-gcc`
- Ubuntu: `{arch}-linux-gnu-gcc`
- Fedora: `{arch}-redhat-linux-gnu-gcc`

Anything that hardcodes `{arch}-linux-gnu-gcc` anywhere *will fail*, cross or not. Just replace it with `${stdenv.cc.targetPrefix}cc`.

Therefore I believe this issue is not actionable and should be closed. Any such issues should be individually fixed in upstream or in packaging.
