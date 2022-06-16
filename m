From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsStatic.stdenv.cc.cc: put static libs in $lib
Date: Thu, 16 Jun 2022 15:56:03 +0000
Message-ID: <163489.c1157837102@nixpkgs.nixlore.dev>
In-Reply-To: <163489@nixpkgs.nixlore.dev>
References: <163489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163489#issuecomment-1157837102
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some research, and it seems like when GCC is built with `--disable-shared` everything just ends up in libgcc.a, rather than being split between libgcc_s.so, libgcc.a, and libgcc_eh.a.  Interestingly, if I just change libunwind to always use libgcc rather than libgcc_eh, the non-static `pkgsMusl.libunwind` still builds.  So maybe we can just always use libgcc instead of libgcc_eh?  I need to do a bit more experimentation.

I'm also confused that you were able to fix `pkgsStatic.python3Minimal` by just removing the linker flag all together.  I'm going to check whether it's still needed in the other cases / why it was added in the first place.
