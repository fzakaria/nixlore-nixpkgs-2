From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python (distutils): Set LDSHARED for cross compilation
Date: Sat, 20 Jun 2020 15:34:17 +0000
Message-ID: <91171.c647010493@nixpkgs.nixlore.dev>
In-Reply-To: <91171@nixpkgs.nixlore.dev>
References: <91171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91171#issuecomment-647010493
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should not nuke all references, but instead remove only `/include` references. Also, we can replace `gcc ...` with `$CC ...` in `_sysconfigdata__linux_x86_64-linux-gnu.py`. We just need to find a way now to set the variables, in that file, so it works for all architectures.

We could also modify the `_init_posix` function to read a JSON file with our overrides, maybe even the filename passed as environment variable.
