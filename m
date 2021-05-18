From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compiller mismatch, bootstrap is leaking into stdenv
Date: Tue, 18 May 2021 15:53:20 +0000
Message-ID: <123467.c843289121@nixpkgs.nixlore.dev>
In-Reply-To: <123467@nixpkgs.nixlore.dev>
References: <123467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123467#issuecomment-843289121
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are several libraries that are compiled using GCC8 - off the top of my head its `gmp`, `mpfr`, `mpc`, `glibc` (possibly more)

#### Issues that I see:
- No GCC 10 compiler optimization improvements (Other dependencies besides `glibc` are not exposed externally. As for Glibc - of course, it is used everywhere and I guess one my say that it is a performance-critical package)
- Compiler compatibility. As far as I am aware currently there are no issues with it, but it really makes me wonder what would it take for such issues to appear. :thinking: 

#### Stdenv design
And yes, I agree about the trust of bootstrap. But can we also agree that an additional stage should be added at some point? Also, do you guys think that this is more of an RFC material kind of issue? Or not big enough?

#### From my perspective:
We trust bootstrap-tools that it will produce binaries that generate correct output (gcc) - but nixpkgs needs an additional stage to make sure that output is correctly optimized as well (gcc/glibc).
