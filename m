From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: add support for static build
Date: Wed, 07 Oct 2020 07:40:20 +0000
Message-ID: <97386.c704756288@nixpkgs.nixlore.dev>
In-Reply-To: <97386@nixpkgs.nixlore.dev>
References: <97386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97386#issuecomment-704756288
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KAction I don't have merge permissions. But as i'm looking at this again, the normal build still works as expected, but i am not able to get the static build working.

I tried `nix-build -A pkgsStatic.tinycdb`, my expectation was that this would create a static version, but it fails with:
```
 setting SOURCE_DATE_EPOCH to timestamp 1336746967 of file tinycdb-0.78/debian/rules
  patching sources
  updateAutotoolsGnuConfigScriptsPhase
  configuring
  no configure script, doing nothing
  building
  build flags: SHELL=/nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash prefix=\$\(out\) CC=cc AR=ar RANLIB=ranlib static
  cc -O -D_FILE_OFFSET_BITS=64 -c cdb_init.c
  /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash: cc: command not found
```

The build logic may work for a cross compilation to static, i did not test that.
