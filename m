From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyclip: 0.6.0 -> 0.7.0
Date: Mon, 21 Nov 2022 11:29:57 +0000
Message-ID: <198936.c1321912892@nixpkgs.nixlore.dev>
In-Reply-To: <198936@nixpkgs.nixlore.dev>
References: <198936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198936#issuecomment-1321912892
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly needs tests deactivated:
```
wrapping `/nix/store/m8r6wfbbs36swmshbjfcky12wcb808w1-python3.10-pyclip-0.7.0/bin/pyclip'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
============================= test session starts ==============================
platform linux -- Python 3.10.8, pytest-7.1.3, pluggy-1.0.0
rootdir: /build/source
collected 23 items                                                             

tests/test_clipboard.py F.....sss.ssss.........                          [100%]

=================================== FAILURES ===================================
________________________________ test_copypaste ________________________________

    def test_copypaste():
        clip.copy('foo')
>       assert clip.paste()

tests/test_clipboard.py:19: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
/nix/store/m8r6wfbbs36swmshbjfcky12wcb808w1-python3.10-pyclip-0.7.0/lib/python3.10/site-packages/pyclip/__init__.py:42: in paste
    return DEFAULT_CLIPBOARD.paste(*args, **kwargs)
/nix/store/m8r6wfbbs36swmshbjfcky12wcb808w1-python3.10-pyclip-0.7.0/lib/python3.10/site-packages/pyclip/xclip_clip.py:99: in paste
    t for t in subprocess.check_output(args + ['-t', 'TARGETS'], text=True).splitlines() if t.islower()
/nix/store/qc8rlhdcdxaf6dwbvv0v4k50w937fyzj-python3-3.10.8/lib/python3.10/subprocess.py:421: in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

input = None, capture_output = False, timeout = None, check = True
popenargs = (['/nix/store/dxpa2ahnf1swpj84yc8nwzy85ly44289-xclip-0.13/bin/xclip', '-o', '-selection', 'clipboard', '-t', 'TARGETS'],)
kwargs = {'stdout': -1, 'text': True}
process = <Popen: returncode: 1 args: ['/nix/store/dxpa2ahnf1swpj84yc8nwzy85ly44289-xc...>
stdout = '', stderr = None, retcode = 1

    def run(*popenargs,
            input=None, capture_output=False, timeout=None, check=False, **kwargs):
        """Run command with arguments and return a CompletedProcess instance.
    
        The returned instance will have attributes args, returncode, stdout and
        stderr. By default, stdout and stderr are not captured, and those attributes
        will be None. Pass stdout=PIPE and/or stderr=PIPE in order to capture them,
        or pass capture_output=True to capture both.
    
        If check is True and the exit code was non-zero, it raises a
        CalledProcessError. The CalledProcessError object will have the return code
        in the returncode attribute, and output & stderr attributes if those streams
        were captured.
    
        If timeout is given, and the process takes too long, a TimeoutExpired
        exception will be raised.
    
        There is an optional argument "input", allowing you to
        pass bytes or a string to the subprocess's stdin.  If you use this argument
        you may not also use the Popen constructor's "stdin" argument, as
        it will be used internally.
    
        By default, all communication is in bytes, and therefore any "input" should
        be bytes, and the stdout and stderr will be bytes. If in text mode, any
        "input" should be a string, and stdout and stderr will be strings decoded
        according to locale encoding, or by "encoding" if set. Text mode is
        triggered by setting any of text, encoding, errors or universal_newlines.
    
        The other arguments are the same as for the Popen constructor.
        """
        if input is not None:
            if kwargs.get('stdin') is not None:
                raise ValueError('stdin and input arguments may not both be used.')
            kwargs['stdin'] = PIPE
    
        if capture_output:
            if kwargs.get('stdout') is not None or kwargs.get('stderr') is not None:
                raise ValueError('stdout and stderr arguments may not be used '
                                 'with capture_output.')
            kwargs['stdout'] = PIPE
            kwargs['stderr'] = PIPE
    
        with Popen(*popenargs, **kwargs) as process:
            try:
                stdout, stderr = process.communicate(input, timeout=timeout)
            except TimeoutExpired as exc:
                process.kill()
                if _mswindows:
                    # Windows accumulates the output in a single blocking
                    # read() call run on child threads, with the timeout
                    # being done in a join() on those threads.  communicate()
                    # _after_ kill() is required to collect that and add it
                    # to the exception.
                    exc.stdout, exc.stderr = process.communicate()
                else:
                    # POSIX _communicate already populated the output so
                    # far into the TimeoutExpired exception.
                    process.wait()
                raise
            except:  # Including KeyboardInterrupt, communicate handled that.
                process.kill()
                # We don't call process.wait() as .__exit__ does that for us.
                raise
            retcode = process.poll()
            if check and retcode:
>               raise CalledProcessError(retcode, process.args,
                                         output=stdout, stderr=stderr)
E               subprocess.CalledProcessError: Command '['/nix/store/dxpa2ahnf1swpj84yc8nwzy85ly44289-xclip-0.13/bin/xclip', '-o', '-selection', 'clipboard', '-t', 'TARGETS']' returned non-zero exit status 1.

/nix/store/qc8rlhdcdxaf6dwbvv0v4k50w937fyzj-python3-3.10.8/lib/python3.10/subprocess.py:526: CalledProcessError
----------------------------- Captured stderr call -----------------------------
Error: target TARGETS not available
=========================== short test summary info ============================
FAILED tests/test_clipboard.py::test_copypaste - subprocess.CalledProcessErro...
=================== 1 failed, 15 passed, 7 skipped in 0.67s ====================
error: builder for '/nix/store/2d9qsbkgr8n63xvym6jkzn0ma14mh53x-python3.10-pyclip-0.7.0.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/vripf3jvsv7q708yn2mc91f68ml52qh8-waydroid-1.3.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k54v8l0n259s1bgy1zfva2fpjgc9m494-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/r4kay4j5ags5bwvk5msika49wjbsm16r-unit-waydroid-container.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/iqiyc1r6gpps51bk8xjaxp64zwbq75kf-nixos-system-lenix-22.11pre-git.drv' failed to build
```
