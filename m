From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to build gcc9.4 due to signal 11 (Segmentation fault)
Date: Sun, 05 Dec 2021 08:08:58 +0000
Message-ID: <148391.c986185047@nixpkgs.nixlore.dev>
In-Reply-To: <148391@nixpkgs.nixlore.dev>
References: <148391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148391#issuecomment-986185047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think I understood what you meant.  Either way, our pure platforms (including `aarch64-linux`) begin with a small-ish set of binaries and bootstrap everything from that.  It's quite a complicated process spanning many derivations, and some packages get built multiple times there.

Now for `aarch64-linux` the `gcc9` attribute is the default compiler, meaning its build is part of the bootstrapping process.  Other compilers (and "normal packages") are not part of this, and they simply use the resulting stdenv (which includes the default compiler, tools, etc.)
