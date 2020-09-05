From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] initrd: cross compile fix
Date: Sat, 05 Sep 2020 10:43:59 +0000
Message-ID: <96005.c687588449@nixpkgs.nixlore.dev>
In-Reply-To: <96005@nixpkgs.nixlore.dev>
References: <96005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96005#issuecomment-687588449
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aaah, good catch. One way around this, though awful (sweat_smile), is to require a function like `compressor = pkgs: "${lib.getBin pkgs.xz}/bin/xz";`… Maybe a decent middle ground would be providing these strings as handy defaults, with the function as an "escape hatch"? This is very much a matter of opinion and I'm not sure what mine is yet.

Yes, its somewhat unfortunate that we don't have a canonical way to get *the* binary contained in a package. Another way I can think of, would be for the user to pass in tuples like `{ package = "..."; binary = ".."; }` (as an escape hatch).

But really the proper solution I think is to have a function in `lib` which extracts the path the binary out of a package, and fails at build time if it can't figure it out.
