From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.6.7.post1 -> 1.8.0
Date: Sun, 17 Sep 2023 20:19:41 +0000
Message-ID: <255379.r1630121817@nixpkgs.nixlore.dev>
In-Reply-To: <255379@nixpkgs.nixlore.dev>
References: <255379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255379#pullrequestreview-1630121817
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hmmm, this is a bit of a weird one. It looks like this is failing because of a deprecation warning:
```
Traceback (most recent call last):
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/runpy.py", line 196, in _run_module_as_main
    return _run_code(code, main_globals, None,
  File "/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/lib/python3.10/runpy.py", line 86, in _run_code
    exec(code, run_globals)
  File "/nix/store/wbk5b683rzzj0xqb90zv1blx1j2zrpvr-python3.10-debugpy-1.7.0/lib/python3.10/site-packages/debugpy/adapter/../../debugpy/launcher/../../debugpy/__main__.py", line 39, in <module>
    cli.main()
  File "/nix/store/wbk5b683rzzj0xqb90zv1blx1j2zrpvr-python3.10-debugpy-1.7.0/lib/python3.10/site-packages/debugpy/adapter/../../debugpy/launcher/../../debugpy/../debugpy/server/cli.py", line 430, in main
    run()
  File "/nix/store/wbk5b683rzzj0xqb90zv1blx1j2zrpvr-python3.10-debugpy-1.7.0/lib/python3.10/site-packages/debugpy/adapter/../../debugpy/launcher/../../debugpy/../debugpy/server/cli.py", line 284, in run_file
    runpy.run_path(target, run_name="__main__")
  File "/nix/store/wbk5b683rzzj0xqb90zv1blx1j2zrpvr-python3.10-debugpy-1.7.0/lib/python3.10/site-packages/debugpy/_vendored/pydevd/_pydevd_bundle/pydevd_runpy.py", line 321, in run_path
    return _run_module_code(code, init_globals, run_name,
  File "/nix/store/wbk5b683rzzj0xqb90zv1blx1j2zrpvr-python3.10-debugpy-1.7.0/lib/python3.10/site-packages/debugpy/_vendored/pydevd/_pydevd_bundle/pydevd_runpy.py", line 135, in _run_module_code
    _run_code(code, mod_globals, init_globals,
  File "/nix/store/wbk5b683rzzj0xqb90zv1blx1j2zrpvr-python3.10-debugpy-1.7.0/lib/python3.10/site-packages/debugpy/_vendored/pydevd/_pydevd_bundle/pydevd_runpy.py", line 124, in _run_code
    exec(code, run_globals)
  File "/build/pytest-of-nixbld/pytest-0/popen-gw9/test_gevent_program_launch_0/code_to_debug.py", line 7, in <module>
    monkey.patch_all()
  File "/nix/store/r9jk4ynzh95jw9xijcf89d66a4kqc6dc-python3.10-gevent-22.10.2/lib/python3.10/site-packages/gevent/monkey.py", line 1253, in patch_all
    from gevent import events
  File "/nix/store/r9jk4ynzh95jw9xijcf89d66a4kqc6dc-python3.10-gevent-22.10.2/lib/python3.10/site-packages/gevent/events.py", line 74, in <module>
    from pkg_resources import iter_entry_points
  File "/nix/store/4mm6znbhkrxm02q9gda7xwfqj7dnc53r-python3.10-setuptools-68.0.0/lib/python3.10/site-packages/pkg_resources/__init__.py", line 118, in <module>
    warnings.warn(
DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
```
There was an issue open for this at https://github.com/microsoft/debugpy/issues/1375, which should've been fixed by https://github.com/microsoft/debugpy/pull/1374? I have a feeling that their workaround is designed for their specific CI environment, and still fails under a nix build.

I think it'd make sense to just skip the test and leave a note of it, something like this:
```nix
  disabledTests = [
    # DeprecationWarning: pkg_resources is deprecated as an API
    # Supposedly fixed in https://github.com/microsoft/debugpy/pull/1374,
    # but still fails for a nix build
    "test_gevent"
  ];
```
Oh also:
- ~It looks like we don't need to disable `test_flask_breakpoint_multiproc` anymore~
- Now that `fetchpatch` is no longer needed, it should be removed as an argument at the top of the file
