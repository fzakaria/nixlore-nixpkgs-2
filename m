From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] meson: 0.61.2 -> 0.63.0
Date: Tue, 09 Aug 2022 15:05:55 +0000
Message-ID: <171069.c1209504841@nixpkgs.nixlore.dev>
In-Reply-To: <171069@nixpkgs.nixlore.dev>
References: <171069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1209504841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the 0.62.2 broke bubblewrap:

```
Installing /build/source/completions/bash/bwrap to /nix/store/f4s20nam5yma6cv6dqsyxzvgd19nmjgs-bash-completion-2.11/share/bash-completion/completions
Traceback (most recent call last):
  File "/nix/store/nwm995v6r624vmpij094qlya864mzjpa-meson-0.63.0/lib/python3.10/site-packages/mesonbuild/mesonmain.py", line 151, in run
    return options.run_func(options)
  File "/nix/store/nwm995v6r624vmpij094qlya864mzjpa-meson-0.63.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 766, in run
    installer.do_install(datafilename)
  File "/nix/store/nwm995v6r624vmpij094qlya864mzjpa-meson-0.63.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 549, in do_install
    self.install_data(d, dm, destdir, fullprefix)
  File "/nix/store/nwm995v6r624vmpij094qlya864mzjpa-meson-0.63.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 593, in install_data
    if self.do_copyfile(fullfilename, outfilename, makedirs=(dm, outdir)):
  File "/nix/store/nwm995v6r624vmpij094qlya864mzjpa-meson-0.63.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 424, in do_copyfile
    self.copy2(from_file, to_file)
  File "/nix/store/nwm995v6r624vmpij094qlya864mzjpa-meson-0.63.0/lib/python3.10/site-packages/mesonbuild/minstall.py", line 324, in copy2
    shutil.copy2(*args, **kwargs)
  File "/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/lib/python3.10/shutil.py", line 434, in copy2
    copyfile(src, dst, follow_symlinks=follow_symlinks)
  File "/nix/store/rc9cz7z4qlgmsbwvpw2acig5g2rdws46-python3-3.10.5/lib/python3.10/shutil.py", line 256, in copyfile
    with open(dst, 'wb') as fdst:
PermissionError: [Errno 13] Permission denied: '/nix/store/f4s20nam5yma6cv6dqsyxzvgd19nmjgs-bash-completion-2.11/share/bash-completion/completions/bwrap'
```

Possibly due to [passing two variables to `pkgconfig_define`](https://github.com/containers/bubblewrap/blob/8af578d0888356be974cf934cd6b768ca3d670f8/completions/bash/meson.build#L16-L17), I believe the kwarg only supported `list[str;2]` in the past.
