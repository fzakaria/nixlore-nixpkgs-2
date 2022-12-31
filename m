From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Reduce the closure size of various qt6 packages
Date: Sat, 31 Dec 2022 02:03:32 +0000
Message-ID: <208440.c1368146898@nixpkgs.nixlore.dev>
In-Reply-To: <208440@nixpkgs.nixlore.dev>
References: <208440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208440#issuecomment-1368146898
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those new to this issue:

TLDR: there are currently three problems:
- `qtbase.dev` is bloated by propagated `valgrind`
- `out` of `qt6.qt*` without a `dev` output is bloated by propagated `qtbase.dev`
- some packages depending on `qtbase` is bloated by reference to `qtbase.dev` due to `__FILE__` macro in `${qtbase.dev}/include/QtTest/qtestmouse.h`

They are fixed as such:
- removing `valgrind` from the `propagatedBuildInputs` of `qtbase`
- add the missing `dev` output
- `NIX_CFLAGS_COMPILE = [ "-fmacro-prefix-map=${qtbase.dev}=qtbase.dev" ];`

The first two is uncontroversial and easy to implement, while the last one can either be ad hocly fixed in affected packages, or globally as in https://github.com/NixOS/nixpkgs/pull/192778#issuecomment-1257002936
