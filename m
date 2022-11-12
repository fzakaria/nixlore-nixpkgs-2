From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pybind11: don't build tests if cross compiling
Date: Sat, 12 Nov 2022 16:58:51 +0000
Message-ID: <200845.r1178143497@nixpkgs.nixlore.dev>
In-Reply-To: <200845@nixpkgs.nixlore.dev>
References: <200845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200845#pullrequestreview-1178143497
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-DBUILD_TESTING=on` doesn't actually cause the build to fail, does it? Isn't it just useless (but harmless) when cross-compiling.

Ideally `BUILD_TESTING` would be conditional on `doCheck` rather than cross-compilation, but that would require adding the flag in the `preConfigure` hook I think.
