From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wxPython_4_0: remove unused dependencies
Date: Wed, 29 Jul 2020 22:38:16 +0000
Message-ID: <94108.c665966429@nixpkgs.nixlore.dev>
In-Reply-To: <94108@nixpkgs.nixlore.dev>
References: <94108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94108#issuecomment-665966429
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 is indeed correct. If the output (using e.g. diffoscope) doesn't change when the libraries are removed, they are indeed not used at all. And `buildInputs` don't automatically become runtime dependencies, they need to actually be referenced in the final `$out` for that to be the case.

That said, even though all these libraries are removed, some of them are still referenced and used, such as libjpeg:

```
$ nix-shell -p 'python3.withPackages (p: [ p.wxPython_4_0 ])' -I nixpkgs=$PWD \
  --run 'strace python -c "import wx" 2>&1 | grep libjpeg.so'                                                                                                                          
openat(AT_FDCWD, "/nix/store/j8616aadakr67ynjndlnz2qf233svfmz-wxwidgets-3.0.4/lib/libjpeg.so.62", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[...]
openat(AT_FDCWD, "/nix/store/cx86r4i3nwvywqi0l04qfkcj1k07iyrf-libjpeg-turbo-2.0.4/lib/x86_64/libjpeg.so.62", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/cx86r4i3nwvywqi0l04qfkcj1k07iyrf-libjpeg-turbo-2.0.4/lib/libjpeg.so.62", O_RDONLY|O_CLOEXEC) = 3
```

and libtiff:

```
$ nix-shell -p 'python3.withPackages (p: [ p.wxPython_4_0 ])' -I nixpkgs=$PWD \
  --run 'strace python -c "import wx" 2>&1 | grep libtiff.so'
openat(AT_FDCWD, "/nix/store/j8616aadakr67ynjndlnz2qf233svfmz-wxwidgets-3.0.4/lib/libtiff.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[...]
openat(AT_FDCWD, "/nix/store/824zv3ch52nshl9yzgn7byrjgb36iib2-libtiff-4.1.0/lib/x86_64/libtiff.so.5", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/824zv3ch52nshl9yzgn7byrjgb36iib2-libtiff-4.1.0/lib/libtiff.so.5", O_RDONLY|O_CLOEXEC) = 3
```

Maybe more.

I think the best thing to do here is to figure out if wxPython's build would complain about missing libraries. Because if it does, then we don't have to worry, since the build here passes and can therefore find all necessary libraries.
