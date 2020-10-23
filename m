From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] valgrind: disable on darwin
Date: Fri, 23 Oct 2020 06:12:35 +0000
Message-ID: <101442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101442
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our macOS SDKs are from 10.12 but our cctools is from 10.14 so I think that basically kills off `valgrind` on darwin as upstream doesn't support it on >= 10.13 and no one seems to be building it on >= 10.14.

> https://valgrind.org/
> 22 June 2020: valgrind-3.16.1 is available. This release supports: .... X86/MacOSX 10.12 and AMD64/MacOSX 10.12.

> [homebrew valgrind](https://github.com/Homebrew/homebrew-core/blob/bc253ed78337eaa551bc5abfb4a3a4753b3c5c8b/Formula/valgrind.rb#L10)
> depends_on maximum_macos: :high_sierra

> [macports valgrind](https://github.com/macports/macports-ports/blob/3125ff6b29f31c7ab1612ddce69a59d7bbb1a4b3/devel/valgrind/Portfile#L123)
>  is not presently compatible with macOS Mojave or newer
___

The `libpsl` commit should be enough to unblock `nixpkgs-unstable`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101442
base-commit: c05803df2da2a410575d1c2725a8fd1182c5ca72
