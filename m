From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Mon, 17 Jul 2023 09:13:26 +0000
Message-ID: <243642.c1637660460@nixpkgs.nixlore.dev>
In-Reply-To: <243642@nixpkgs.nixlore.dev>
References: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642#issuecomment-1637660460
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Prior to those commits, we were shipping a _simply broken_ cross-compiler which would produce `glibc`s that were unable to find `libgcc_s` _at all_. That's why the closures were smaller before those commits -- they were missing essential libraries!

Wasn't aware of that! To be honest I haven't actually tried running anything I've cross-compiled yet. I'm happy to pull in `libgcc` but I'm pretty sure `glibc.dev` isn't needed at runtime.

> Are you sure about that? The binaries on Hydra all have unstripped `libgcc_so.s.1`. None of them have any requisites (`nix-store -qR`).

Yeah, `file` says `not stripped` because not everything has been stripped, only the debug symbols. Note that yours don't say `with debug_info` but the ARM one does.

> I think the problem here isn't stripping, it's that your outpath has requisites that it shouldn't.

The only place `glibc.dev` appears in the outpath is in the debug section of `libgcc`.
