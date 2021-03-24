From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [python-unstable] WIP: python3Packages.jupyterlab-widgets: init
Date: Wed, 24 Mar 2021 19:09:24 +0000
Message-ID: <117506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117506
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Needed for jupyterlab update, turned out to be more than a trivial build, so breaking out this work into another PR

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

current progress:
```
Executing setuptoolsBuildPhase
Skipping npm install as requested.
setup.py:18: DeprecatedWarning: ensure_python is deprecated as of 0.7 and will be removed in 1.0. Use `setuptools` `python_requires` instead
  ensure_python(">=3.6")
setup.py:43: DeprecatedWarning: create_cmdclass is deprecated as of 0.8 and will be removed in 1.0. "
Use `wrap_installers` to handle prebuild steps in cmdclass.
Use `get_data_files` to handle data files.
Use `include_package_data=True` and `MANIFEST.in` for package data.

  cmdclass = create_cmdclass(
setup.py:54: DeprecatedWarning: install_npm is deprecated as of 0.8 and will be removed in 1.0. Use `npm_builder` and `wrap_installers`
  jsbuild.append(install_npm(HERE, build_cmd="build:prod", npm=["jlpm"]))
running build_ext
running bdist_wheel
running jsdeps
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 92, in <module>
    setuptools.setup(**setup_args)
  File "/nix/store/i5mq4hd60jpfw388kpxd3qzhr8czlfz2-python3.8-setuptools-54.2.0/lib/python3.8/site-packages/setuptools/__init__.py", line 153, in setup
    return distutils.core.setup(**attrs)
  File "/nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/lib/python3.8/distutils/core.py", line 148, in setup
    dist.run_commands()
  File "/nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/lib/python3.8/distutils/dist.py", line 966, in run_commands
    self.run_command(cmd)
  File "/nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/lib/python3.8/distutils/dist.py", line 985, in run_command
    cmd_obj.run()
  File "/nix/store/g4w68q0fskzlx30fc0a9nf0k1mk1d7hg-python3.8-jupyter-packaging-0.8.0/lib/python3.8/site-packages/jupyter_packaging/setupbase.py", line 581, in run
    [self.run_command(cmd) for cmd in cmds]
  File "/nix/store/g4w68q0fskzlx30fc0a9nf0k1mk1d7hg-python3.8-jupyter-packaging-0.8.0/lib/python3.8/site-packages/jupyter_packaging/setupbase.py", line 581, in <listcomp>
    [self.run_command(cmd) for cmd in cmds]
  File "/nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/lib/python3.8/distutils/cmd.py", line 313, in run_command
    self.distribution.run_command(command)
  File "/nix/store/555digis0k4642hmvd0pwzvc2aw5gn09-python3-3.8.8/lib/python3.8/distutils/dist.py", line 985, in run_command
    cmd_obj.run()
  File "/nix/store/g4w68q0fskzlx30fc0a9nf0k1mk1d7hg-python3.8-jupyter-packaging-0.8.0/lib/python3.8/site-packages/jupyter_packaging/setupbase.py", line 296, in run
    c.run()
  File "/nix/store/g4w68q0fskzlx30fc0a9nf0k1mk1d7hg-python3.8-jupyter-packaging-0.8.0/lib/python3.8/site-packages/jupyter_packaging/setupbase.py", line 556, in run
    builder()
NameError: name 'builder' is not defined
builder for '/nix/store/vcbg4s5k38zb8s73njsgg5nm4w930yx0-python3.8-jupyterlab-widgets-1.0.0.drv' failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117506
base-commit: 8e7a54fc2cdf22092e63ecd243a48e825997405a
