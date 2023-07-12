From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.28.1 -> 0.29.0
Date: Wed, 12 Jul 2023 12:01:04 +0000
Message-ID: <242896.c1632401431@nixpkgs.nixlore.dev>
In-Reply-To: <242896@nixpkgs.nixlore.dev>
References: <242896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242896#issuecomment-1632401431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin tests are unhappy....
```
======================================================================
ERROR: test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten) (argv='bash -s arg1 --rcfile rcfile')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.29.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 352, in run_test
    pty.wait_till(lambda: wait_string in pty.screen_contents())
    argv = 'bash -s arg1 --rcfile rcfile'
    assert_not_in = True
    excluded = ()
    expected = ('rcfile',)
    pty = <kitty_tests.PTY object at 0x1081a05e0>
    rc = 'echo ok;read'
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_bash_integration>
    setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x1090d0af0>
    wait_string = 'ok'
  File "/private/tmp/nix-build-kitty-0.29.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 296, in wait_till
    raise TimeoutError(f'The condition was not met. Screen contents: \n {repr(self.screen_contents())}')
    end_time = 16339622.9105604
    q = <function ShellIntegration.test_bash_integration.<locals>.run_test.<locals>.<lambda> at 0x1091cd510>
    self = <kitty_tests.PTY object at 0x1081a05e0>
    timeout = 10
TimeoutError: The condition was not met. Screen contents: 
 '[profile]\n[.bash_profile]\nPROMPT $ '
======================================================================
FAIL: test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten) (argv='bash')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.29.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 358, in run_test
    self.assertIn(f'[{x}]', q)
    argv = 'bash'
    assert_not_in = False
    excluded = ()
    expected = ('bash.bashrc', '.bashrc')
    pty = <kitty_tests.PTY object at 0x1088f73a0>
    q = '[profile]\n[.bash_profile]\nPROMPT $ '
    rc = ''
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_bash_integration>
    setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x1090d0af0>
    wait_string = 'PROMPT $'
    x = 'bash.bashrc'
AssertionError: '[bash.bashrc]' not found in '[profile]\n[.bash_profile]\nPROMPT $ '
======================================================================
FAIL: test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten) (argv='bash --rcfile rcfile')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.29.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 358, in run_test
    self.assertIn(f'[{x}]', q)
    argv = 'bash --rcfile rcfile'
    assert_not_in = False
    excluded = ()
    expected = ('bash.bashrc', 'rcfile')
    pty = <kitty_tests.PTY object at 0x108f21a80>
    q = '[profile]\n[.bash_profile]\nPROMPT $ '
    rc = ''
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_bash_integration>
    setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x1090d0af0>
    wait_string = 'PROMPT $'
    x = 'bash.bashrc'
AssertionError: '[bash.bashrc]' not found in '[profile]\n[.bash_profile]\nPROMPT $ '
======================================================================
FAIL: test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten) (argv='bash --init-file rcfile')
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.29.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 358, in run_test
    self.assertIn(f'[{x}]', q)
    argv = 'bash --init-file rcfile'
    assert_not_in = False
    excluded = ()
    expected = ('bash.bashrc', 'rcfile')
    pty = <kitty_tests.PTY object at 0x10807af80>
    q = '[profile]\n[.bash_profile]\nPROMPT $ '
    rc = ''
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_bash_integration>
    setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x1090d0af0>
    wait_string = 'PROMPT $'
    x = 'bash.bashrc'
AssertionError: '[bash.bashrc]' not found in '[profile]\n[.bash_profile]\nPROMPT $ '
======================================================================
FAIL: test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.29.0.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 381, in test_bash_integration
    self.ae(env.get('ES'), 'a\n `b` c\n$d', f'Screen contents: {pty.screen_contents()!r}')
    env = {'BASH_SILENCE_DEPRECATION_WARNING': '1', 'KITTY_INSTALLATION_DIR': '/private/tmp/nix-build-kitty-0.29.0.drv-0/source', 'LANG': 'en_US.UTF-8'}
    ps1 = 'line1\nprompt> '
    pty = <kitty_tests.PTY object at 0x108f22dd0>
    q = '/private/tmp/nix-build-kitty-0.29.0.drv-0/tmpgvmpel70/testing-cwd-notification-🐱'
    redrawn = <function ShellIntegration.test_bash_integration.<locals>.redrawn at 0x108fd2cb0>
    run_test = <function ShellIntegration.test_bash_integration.<locals>.run_test at 0x1090d09d0>
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_bash_integration>
    setup_env = <function ShellIntegration.test_bash_integration.<locals>.setup_env at 0x1090d0af0>
AssertionError: None != 'a\n `b` c\n$d' : Screen contents: '[profile]\n[.bash_profile]\nclone-in-kitty\nPROMPT $ clone-in-kitty\nPROMPT $ '
----------------------------------------------------------------------
```
