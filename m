From: "marzzzello" <marzzzello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3, i3-gaps: 4.18.3 -> 4.19
Date: Tue, 12 Jan 2021 16:17:44 +0000
Message-ID: <109106.c758767563@nixpkgs.nixlore.dev>
In-Reply-To: <109106@nixpkgs.nixlore.dev>
References: <109106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109106#issuecomment-758767563
X-GitHub-Login: marzzzello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed `which` and changed `pkgconfig` to `pkg-config`.
And I added i3-gaps. 
python39Packages.powerline still fails to build.
Any ideas how to fix this? @SuperSandro2000
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/marcel/.cache/nixpkgs-review/pr-109106-4/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/f8gfdpqmjvb5lbf3wm824jszh6fc2iq1-python3.9-pyuv-1.2.0.drv' failed with exit code 1; last 10 log lines:
  src/pyuv.c:72:5: warning: ‘PyEval_InitThreads’ is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
     72 |     PyEval_InitThreads();
        |     ^~~~~~~~~~~~~~~~~~
  In file included from /nix/store/3g9596lia3mdr753amydqs6ilr4iaf1m-python3-3.9.1/include/python3.9/Python.h:145,
                   from src/pyuv.h:7,
                   from src/pyuv.c:2:
  /nix/store/3g9596lia3mdr753amydqs6ilr4iaf1m-python3-3.9.1/include/python3.9/ceval.h:130:37: note: declared here
    130 | Py_DEPRECATED(3.9) PyAPI_FUNC(void) PyEval_InitThreads(void);
        |                                     ^~~~~~~~~~~~~~~~~~
  error: command '/nix/store/d2fqghv083a8q7j8sjb2m5q6i840h691-gcc-wrapper-10.2.0/bin/gcc' failed with exit code 1
cannot build derivation '/nix/store/s5p8jclks8j34sp395b0640br985xknh-python3.9-powerline-2.8.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kla3rfr9pczssss5l53milhhq09wdmbk-env.drv': 1 dependencies couldn't be built
[25 built (1 failed), 1 copied (0.2 MiB), 0.0 MiB DL]
error: build of '/nix/store/kla3rfr9pczssss5l53milhhq09wdmbk-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/109106
1 package failed to build:
python39Packages.powerline

21 packages built:
autotiling flashfocus i3 i3-balance-workspace i3-gaps i3-layout-manager i3-resurrect i3-wk-switch i3altlayout polybarFull powerline python37Packages.i3ipc python37Packages.powerline python37Packages.py3status python38Packages.i3ipc python38Packages.py3status python39Packages.i3ipc python39Packages.py3status raiseorlaunch sway-contrib.inactive-windows-transparency xkb-switch-i3
```
