From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: aarch64-linux: gcc9 -> gcc12
Date: Sun, 12 Feb 2023 17:27:37 +0000
Message-ID: <207135.c1427086950@nixpkgs.nixlore.dev>
In-Reply-To: <207135@nixpkgs.nixlore.dev>
References: <207135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207135#issuecomment-1427086950
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built my VM test environment which is a stock Xfce + Firefox + a few miscellaneous daemons and packages. Everything seems to build and work except for two simple issues:
* `orc` has a [known test failure](https://gitlab.freedesktop.org/gstreamer/orc/-/issues/41) on aarch64 and GCC 12 quite possibly due to a GCC bug. Just disabled the tests and it seems to work fine.
* `vte` won't link under `clangStdenv` anymore due to some C++ string ABI mismatch, reverting that change and just using the regular now-GCC-12 stdenv and it works.
