From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Thu, 19 May 2022 07:57:57 +0000
Message-ID: <170545.c1131366515@nixpkgs.nixlore.dev>
In-Reply-To: <170545@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#issuecomment-1131366515
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well @ofborg agrees that "fixes" it.

The situation on `darwin` is gnarlier. I've got a hacky patch I'll push for now that fixes the `compinit` related issues like,
```
TimeoutError: The condition was not met. Screen contents: 
 'UNTAR_DONE\nzsh compinit: insecure directories and files, run compaudit for list.\nIgnore insecure directories and files and continue [y] or abort compinit [n]? '
```
but I'm a little mystified by this one:
```
======================================================================
FAIL: test_ssh_login_shell_detection (kitty_tests.ssh.SSHKitten) (sh='zsh', method='using_id')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.25.0.drv-0/source/kitty_tests/ssh.py", line 204, in test_ssh_login_shell_detection
    self.assertIn(expected_login_shell, pty.screen_contents())
    expected_login_shell = '/sbin/nologin'
    m = 'using_id'
    methods = ['using_python', 'using_id']
    pty = <kitty_tests.PTY object at 0x113ecffa0>
    pwd = <module 'pwd' (built-in)>
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_login_shell_detection>
    sh = 'python3'
    tdir = '/private/tmp/nix-build-kitty-0.25.0.drv-0/tmpby7dpqd2'
AssertionError: '/sbin/nologin' not found in 'UNTAR_DONE\n/bin/sh'
```
EDIT: I assume it's due to the build user's shell being set to `nologin`.
