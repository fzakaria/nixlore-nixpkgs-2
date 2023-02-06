From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "wayland: mark as broken on darwin""
Date: Mon, 06 Feb 2023 09:04:03 +0000
Message-ID: <214895.c1418736075@nixpkgs.nixlore.dev>
In-Reply-To: <214895@nixpkgs.nixlore.dev>
References: <214895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214895#issuecomment-1418736075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I explained, a Wayland package on macOS is useful because of wayland-scanner (which is in the `bin` output, hence you not finding it in https://github.com/NixOS/nixpkgs/pull/214828#issuecomment-1418660135).  Wayland can be built for all Unixes to provide wayland-scanner, and it is necessary to have when cross-compiling to Linux.

Indeed `wayland.meta.platforms` does include Darwin, but this is correct, as the package does build for Darwin and contain useful functionality.  It does not include _all_ functionality, but that's not something that `meta.platforms` can encode.

In spite of this, if you still think this change is the right thing to do, then I would like to suggest we ask for third opinions from my co-maintainers of the Wayland package: @primeos @codyopel.
