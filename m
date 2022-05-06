From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-credential-helpers: add meta.mainProgram for darwin
Date: Fri, 06 May 2022 17:54:07 +0000
Message-ID: <171749.c1119854510@nixpkgs.nixlore.dev>
In-Reply-To: <171749@nixpkgs.nixlore.dev>
References: <171749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171749#issuecomment-1119854510
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's how I think about it.

I like `nix run`, and I use it a lot. I don't like adding a package to my config unless I use it regularly, and I prefer it to dropping into a sub shell with `nix shell` or `nix-shell`. So it makes me a little sad every time I try `nix run` and it fails.

My take on when it makes sense to bless an executable as `mainProgram` (aside from the obvious case where the package's `name` or `pname` differ from the single executable it provides, e.g., `gnutar` and `tar`) are cases where, 
* even though the package provides a single executable it's not the primary use of the package, it's still something folks might want to run for it's own sake, as is often the case with libraries; and
*  even though the package provides multiple executables (that don't match the package's `name` or `pname`) one of those executables is obviously the one folks would expect to be the `mainProgram`.

For this package it seems pretty reasonable to me, since on Darwin `docker-credential-osxkeychain` is the only executable provided, to bless it as the `mainProgram` on that platform to enable it to work with `nix run`. So absent other good arguments (which might very well exists, I haven't thought about this very hard) I don't like the idea of folks on Darwin not having the ability to use `nix run` with this package just because on Linux systems there are multiple executables, none of which should obviously be blessed as the `mainProgram`.

(I should note that I don't actually use this package, so I don't have any actual skin in the game in this particular case.)
