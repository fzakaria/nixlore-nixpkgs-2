From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: environment.memoryAllocator may cause crashes
Date: Fri, 23 Oct 2020 16:23:07 +0000
Message-ID: <100799.c715442486@nixpkgs.nixlore.dev>
In-Reply-To: <100799@nixpkgs.nixlore.dev>
References: <100799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100799#issuecomment-715442486
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One could possible expand the patch to check IN_NIX_SHELL and if it is set to pure do not load /etc/ld-nix.so.preload.

possible but I'm not really convinced.  It would add even more magic and would it be a significant improvement?

If "pure" shells preserve `$HOME`, why not global preloads?  If someone wants a hardened memory allocator _system-wide_, should their development environments be an exception?  I don't know for sure.  Perhaps `nix-shell` is trying to serve too different purposes by the same approach 🤷🏽 and in that situation I'd personally prefer more simplicity.
