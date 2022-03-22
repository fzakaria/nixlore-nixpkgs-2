From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Tue, 22 Mar 2022 06:56:46 +0000
Message-ID: <160343.c1074802589@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1074802589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unsure what causes cairo test failures but I did a new branch from scratch without pending RC and applying patches from this branch as needed by errors and got cairo passing and working.

Yeah, I cannot reproduce on this branch any more either.

> Not experiencing the accesibility submenu not loading on GDM, only 1 icon issue and accesibility options are toggable.

Yeah, the menu works for me too, just the icon shows `image-not-found` fallback.

> Not experiencing gnome-remote-desktop test failure

I am getting the following when I change `doCheck` to `true`.
```
1/2 gnome-remote-desktop/vnc FAIL            4.13s   exit status 1
>>> TEST_SRCDIR=/build/gnome-remote-desktop-42.0 MALLOC_PERTURB_=226 NO_AT_BRIDGE=1 TEST_BUILDDIR=/build/gnome-remote-desktop-42.0/build /build/gnome-remote-desktop-42.0/tests/vnc-test-runner.sh
――――――――――――――――――――――――――――――――――――― ✀  ―――――――――――――――――――――――――――――――――――――
Starting mutter
Traceback (most recent call last):
  File "/build/gnome-remote-desktop-42.0/tests/run-vnc-tests.py", line 94, in <module>
    start_mutter()
  File "/build/gnome-remote-desktop-42.0/tests/run-vnc-tests.py", line 73, in start_mutter
    mutter = subprocess.Popen(['mutter', '--nested', '--wayland'],
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/subprocess.py", line 951, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/lib/python3.9/subprocess.py", line 1821, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'mutter'
――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――

2/2 egl-thread               FAIL            0.17s   killed by signal 5 SIGTRAP
>>> MALLOC_PERTURB_=51 /build/gnome-remote-desktop-42.0/build/tests/egl-thread-test
――――――――――――――――――――――――――――――――――――― ✀  ―――――――――――――――――――――――――――――――――――――
stderr:

** (process:1083): ERROR **: 06:47:46.162: Failed to start EGL thread: Missing extension 'EGL_EXT_platform_base'
――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――――
```
