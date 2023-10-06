From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv's ld `-no_uuid` linker flag breaks normal symbolication for debugging + profiling
Date: Fri, 06 Oct 2023 13:49:44 +0000
Message-ID: <178366.c1750715148@nixpkgs.nixlore.dev>
In-Reply-To: <178366@nixpkgs.nixlore.dev>
References: <178366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178366#issuecomment-1750715148
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug required an ugly workaround for the tinygo package on Darwin: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/tinygo/0003-Use-out-path-as-build-id-on-darwin.patch

If `-no_uuid` produces a non-reproducible build then that's a bug in the linker or the build system. It is _supposed_ to be reproducible.

CC @muscaln
