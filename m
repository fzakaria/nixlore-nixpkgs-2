From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sat, 27 Nov 2021 18:19:33 +0000
Message-ID: <144779.c980780251@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-980780251
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cherry-picked these commits on top of nixpkgs, but cross-compiling e.g. iputils fails:

`nix build -f default.nix pkgsCross.aarch64-multiplatform.iputils`

(Excerpt from) error log
```
error: builder for '/nix/store/qcnmvz869vdc887237ganpkpcklgyznw-iputils-aarch64-unknown-linux-gnu-20210722.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/kmq06b06fxrspgk24q9wz038pqwyghd6-meson-0.60.1/lib/python3.9/site-packages/mesonbuild/mesonlib/universal.py", line 1393, in Popen_safe
       >     p = subprocess.Popen(args, universal_newlines=True, close_fds=False,
       >   File "/nix/store/nqck1zi4rj8sggdwwh1y21dkq3k624fh-python3-3.9.6/lib/python3.9/subprocess.py", line 951, in __init__
       >     self._execute_child(args, executable, preexec_fn, close_fds,
       >   File "/nix/store/nqck1zi4rj8sggdwwh1y21dkq3k624fh-python3-3.9.6/lib/python3.9/subprocess.py", line 1821, in _execute_child
       >     raise child_exception_type(errno_num, err_msg, err_filename)
       > OSError: [Errno 8] Exec format error: 'ldconfig'
       > FAILED: meson-install
       > /nix/store/kmq06b06fxrspgk24q9wz038pqwyghd6-meson-0.60.1/bin/meson install --no-rebuild
       > ninja: build stopped: subcommand failed.
```
I don't know if this is a regression in meson or in the packaging, but this will potentially break quite some cross-compilable packages as-is. I don't really have a list of other things I tried, but I tried some other packages on another day and those resulted in similar errors.
