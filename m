From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Wed, 03 Aug 2022 09:20:55 +0000
Message-ID: <170215.c1203700285@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1203700285
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs: If I were to encounter this error, I think my first intuition would be to look at `platform.gcc` for something like `long-double-format = "ieee"`, in a similar vein to other configuration used in `platform-flags.nix`. I personally wouldn't mind if `ieee` was the default, but you could override it.

Although a check for whether the cpu you're using is compatible with IEEE floats would help a lot, I'm not sure on how we can implement that. It seems GCC checks that in the top-level `configure.ac`, so it would be hard to add our own sanity checks for that.
