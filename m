From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.24.4 -> 0.25.0
Date: Thu, 19 May 2022 02:52:21 +0000
Message-ID: <170545.c1131068189@nixpkgs.nixlore.dev>
In-Reply-To: <170545@nixpkgs.nixlore.dev>
References: <170545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170545#issuecomment-1131068189
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, at least on Linux we are now down to a single error.
```
======================================================================
ERROR: test_ssh_shell_integration (kitty_tests.ssh.SSHKitten)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/kitty_tests/ssh.py", line 230, in test_ssh_shell_integration
    pty.wait_till(lambda: 'kitty=fruity' in pty.screen_contents())
    login_shell = 'zsh'
    num_lines = 2
    ok_login_shell = 'zsh'
    pty = <kitty_tests.PTY object at 0x7ffff52bb940>
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_shell_integration>
    sh = 'zsh'
    tdir = '/build/tmp2wsb1q6r'
    val = ''
  File "/build/source/kitty_tests/__init__.py", line 251, in wait_till
    raise TimeoutError(f'The condition was not met. Screen contents: \n {repr(self.screen_contents())}')
    end_time = 119129.25508707
    q = <function SSHKitten.test_ssh_shell_integration.<locals>.<lambda> at 0x7ffff537dee0>
    self = <kitty_tests.PTY object at 0x7ffff52bb940>
    timeout = 10
TimeoutError: The condition was not met. Screen contents: 
 'UNTAR_DONE\necho "$TERM=fruity"                                                             \nlocalhost% echo "$TERM=fruity"\nxterm-256color=fruity\nlocalhost% '
```
Where the screen contents are,
```
UNTAR_DONE
echo "$TERM=fruity"                                                             
localhost 0.000000e+00cho "$TERM=fruity"
xterm-256color=fruity
localhost% : invalid conversion specification
```
and I believe the test would pass if running `echo "$TERM=fruity"` output `kitty=fruity` instead of `xterm-256color=fruity`.

So maybe something related to the shell integration is failing here?

Kitty source for the test: https://github.com/kovidgoyal/kitty/blob/1d8d669a43554b2bbdaaa2cf6e5bffd459cf882c/kitty_tests/ssh.py#L206-L233
