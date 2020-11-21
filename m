From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spidermonkey_78 fails to build on staging
Date: Sat, 21 Nov 2020 10:15:21 +0000
Message-ID: <104483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104483
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
spidermonkey_78 fails to build on staging.

**To Reproduce**
```
$ nix-build -A spidermonkey_78
this derivation will be built:
  /nix/store/grqcsv7f65wfxmgbpay79gqr75qchaa0-spidermonkey-78.4.0.drv
building '/nix/store/grqcsv7f65wfxmgbpay79gqr75qchaa0-spidermonkey-78.4.0.drv'...
unpacking sources
unpacking source archive /nix/store/mjy9c61qwf4vna4070c7raxc164y5xcf-firefox-78.4.0esr.source.tar.xz
source root is firefox-78.4.0
setting SOURCE_DATE_EPOCH to timestamp 1602668438 of file firefox-78.4.0/sourcestamp.txt
patching sources
configuring
configure flags: --prefix=/nix/store/35sw6iyxy0jijbcdzh6smna9qwyn2a5l-spidermonkey-78.4.0 --with-system-zlib --with-system-nspr --with-system-icu --with-intl-api --enable-readline --enable-shared-js --disable-jemalloc --enable-optimize --enable-release
Creating Python 3 environment
Using base prefix '/nix/store/6985jid6k9f1bcbngkbr8k5m5cf7rhl5-python3-3.8.6'
New python executable in /build/firefox-78.4.0/obj/_virtualenvs/init_py3/bin/python3
Also creating executable in /build/firefox-78.4.0/obj/_virtualenvs/init_py3/bin/python
Command /build/firefox-78.4....init_py3/bin/python3 -m pip config list had error code 1
Traceback (most recent call last):
  File "/build/firefox-78.4.0/third_party/python/virtualenv/virtualenv.py", line 2634, in <module>
    main()
  File "/build/firefox-78.4.0/third_party/python/virtualenv/virtualenv.py", line 860, in main
    create_environment(
  File "/build/firefox-78.4.0/third_party/python/virtualenv/virtualenv.py", line 1179, in create_environment
    install_wheel(to_install, py_executable, search_dirs, download=download)
  File "/build/firefox-78.4.0/third_party/python/virtualenv/virtualenv.py", line 1023, in install_wheel
    _install_wheel_with_search_dir(download, project_names, py_executable, search_dirs)
  File "/build/firefox-78.4.0/third_party/python/virtualenv/virtualenv.py", line 1050, in _install_wheel_with_search_dir
    config = _pip_config(py_executable, python_path)
  File "/build/firefox-78.4.0/third_party/python/virtualenv/virtualenv.py", line 1134, in _pip_config
    config[key] = ast.literal_eval(value)
  File "/nix/store/6985jid6k9f1bcbngkbr8k5m5cf7rhl5-python3-3.8.6/lib/python3.8/ast.py", line 59, in literal_eval
    node_or_string = parse(node_or_string, mode='eval')
  File "/nix/store/6985jid6k9f1bcbngkbr8k5m5cf7rhl5-python3-3.8.6/lib/python3.8/ast.py", line 47, in parse
    return compile(source, filename, mode, flags,
  File "<unknown>", line 1
    __import__(name, globals(), locals(), ['build_time_vars'], 0)
    ^
IndentationError: unexpected indent
Traceback (most recent call last):
  File "../js/src/../../configure.py", line 181, in <module>
    sys.exit(main(sys.argv))
  File "../js/src/../../configure.py", line 52, in main
    sandbox.run(os.path.join(os.path.dirname(__file__), 'moz.configure'))
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 445, in run
    self.include_file(path)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 436, in include_file
    exec_(code, self)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/util.py", line 53, in exec_
    exec(object, globals, locals)
  File "/build/firefox-78.4.0/moz.configure", line 7, in <module>
    include('build/moz.configure/init.configure')
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 773, in include_impl
    self.include_file(what)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 436, in include_file
    exec_(code, self)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/util.py", line 53, in exec_
    exec(object, globals, locals)
  File "/build/firefox-78.4.0/build/moz.configure/init.configure", line 254, in <module>
    def virtualenv_python3(env_python, build_env, mozconfig, help):
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 756, in decorator
    depends = DependsFunction(self, func, dependencies, when=when)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 129, in __init__
    sandbox._value_for(self)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 542, in _value_for
    return self._value_for_depends(obj)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/util.py", line 1018, in method_call
    cache[args] = self.func(instance, *args)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 551, in _value_for_depends
    value = obj.result()
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/util.py", line 1018, in method_call
    cache[args] = self.func(instance, *args)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 155, in result
    return self._func(*resolved_args)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/configure/__init__.py", line 1161, in wrapped
    return new_func(*args, **kwargs)
  File "/build/firefox-78.4.0/build/moz.configure/init.configure", line 357, in virtualenv_python3
    manager.build(python)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/virtualenv.py", line 486, in build
    self.create(python)
  File "/build/firefox-78.4.0/python/mozbuild/mozbuild/virtualenv.py", line 249, in create
    raise Exception(
Exception: Failed to create virtualenv: /build/firefox-78.4.0/obj/_virtualenvs/init_py3 (virtualenv.py retcode: 1)
```
**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@abbradar @lostnet

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Nixpkgs staging at 54cb417ba00a7a1463fcd32fc6f58eae09aa5ce8.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: `spidermonkey_78`
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104483
