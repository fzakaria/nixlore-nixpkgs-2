From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cmake: make check-pc-files hook also check .cmake files
Date: Fri, 11 Aug 2023 21:13:15 +0000
Message-ID: <247474.c1675408195@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474#issuecomment-1675408195
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested whether all LLVMs build yet, but overall I think I got rid of all instances of "improper prefix usage" (in particular, in LLVM 14 it was being used indirectly to calculate install prefix based on the assumption that `LLVM_INSTALL_PACKAGE_DIR` is a relative dir). It's fine from LLVM 15 onwards.

When it comes to the other libraries, it's better to upstream it rather than create hacks (and care needs to be taken to avoid CMake build scripts indirectly relying on relative prefixes where NixOS passes absolute ones, like LLVM 14). I'll try to do it, though I don't have that much time so it will take a while.
