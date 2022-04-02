From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sat, 02 Apr 2022 17:03:53 +0000
Message-ID: <166879.c1086678787@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086678787
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is a temporary solution until libtool is upgraded?

No.

Read the section titled "implementation".  There are two changes, only one of them can be removed when libtool is upgraded.

The one that can be removed is [clearly marked with a comment mentioning this](https://github.com/a-m-joseph/nixpkgs/blob/1ac68d687f40dab0f4b73ec434ccda1dd9bce50b/pkgs/development/tools/misc/libtool/libtool2.nix#L50), and is found in the same file where the `version` will be upgraded, so it isn't likely to be overlooked.

The rest needs to stay due to vendoring in `./configure` scripts.  We can't remove it until every single upstream package re-runs autoreconf, which will basically take decades.  This is needed for the exact same reason that the standard builder has to have [`fixLibtool()`](https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/stdenv/generic/setup.sh#L990) instead of nixpkgs simply patching the libtool source code in `libtool2.nix`.
