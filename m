From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: upgrade aarch64-linux default from 9 to 11
Date: Sun, 23 Oct 2022 16:47:10 +0000
Message-ID: <167726.c1288152384@nixpkgs.nixlore.dev>
In-Reply-To: <167726@nixpkgs.nixlore.dev>
References: <167726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167726#issuecomment-1288152384
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more investigation and `expect` dies with the secret message "libgcc_s.so.1 must be installed for pthread_exit to work" (evidently stderr is closed by the time it's printed; it's visible in strace though). If I add `NIX_LDFLAGS = [ "-lgcc_s" ];` to `expect`, then `dejagnu` builds and the tests work and `protobuf` builds too.

So it looks like the crime isn't really that we copy `libgcc_s.so` into `glibc`, as it's necessary for when `glibc` needs to dynamically load it, but that it ends up with the bootstrap version. Can we extend the bootstrap to build a `glibc` with the right one? I'd guess that not including it and fixing all the packages that secretly need `-lgcc_s` in some cases is a path to great sadness.
