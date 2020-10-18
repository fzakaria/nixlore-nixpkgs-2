From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminator: 1.92 -> 2.1.0
Date: Sun, 18 Oct 2020 11:57:19 +0000
Message-ID: <100472.c711157160@nixpkgs.nixlore.dev>
In-Reply-To: <100472@nixpkgs.nixlore.dev>
References: <100472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100472#issuecomment-711157160
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get the same error inside a nix-shell, using a standalone clone of the upstream repo at v2.0.1:

```
$ nix-shell --pure -p 'python38.withPackages(ps: with ps; [ configobj dbus-python pygobject3 psutil pycairo pytest pytestrunner file intltool gobject-introspection gtk3 keybinder3 libnotify vte wrapGAppsHook ])' -p gtk3 -p gobjectIntrospection -p vte -p gdb
$ export PYTHONPATH=/nix/store/yqny5bp0i6m7y5qfjabiqb2pnmanjrky-python3-3.8.1-env/lib/python3.8/site-packages
$ gdb --args /nix/store/b6f2jl1160slxhyyam11wg4qica6nhhc-python3-3.8.1/bin/python setup.py test
[...]
Reading symbols from /nix/store/b6f2jl1160slxhyyam11wg4qica6nhhc-python3-3.8.1/bin/python...
(No debugging symbols found in /nix/store/b6f2jl1160slxhyyam11wg4qica6nhhc-python3-3.8.1/bin/python)
(gdb) r
Starting program: /nix/store/b6f2jl1160slxhyyam11wg4qica6nhhc-python3-3.8.1/bin/python setup.py test
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/lib/libthread_db.so.1".
[Detaching after fork from child process 1858]
running pytest
Searching for dbus-python
Best match: dbus-python 1.2.16
Processing dbus_python-1.2.16-py3.8-linux-x86_64.egg

Using /home/frijters/repos/terminator/.eggs/dbus_python-1.2.16-py3.8-linux-x86_64.egg
running egg_info
writing terminator.egg-info/PKG-INFO
writing dependency_links to terminator.egg-info/dependency_links.txt
writing requirements to terminator.egg-info/requires.txt
writing top-level names to terminator.egg-info/top_level.txt
reading manifest file 'terminator.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files found matching 'po/.intltool-merge-cache'
writing manifest file 'terminator.egg-info/SOURCES.txt'
running build_ext
============================================================================================================= test session starts =============================================================================================================
platform linux -- Python 3.8.1, pytest-5.3.5, py-1.8.1, pluggy-0.13.1 -- /nix/store/b6f2jl1160slxhyyam11wg4qica6nhhc-python3-3.8.1/bin/python
cachedir: .pytest_cache
rootdir: /home/frijters/repos/terminator, inifile: pytest.ini
collecting ... [Detaching after fork from child process 1865]
collecting 3 items                                                                                                                                                                                                                            
Program received signal SIGTRAP, Trace/breakpoint trap.
0x00007ffff5495c75 in _g_log_abort () from /nix/store/5m1hnzw1fh46viaczdl78sirqa2305cx-glib-2.62.4/lib/libglib-2.0.so.0

```

Not sure where to go from here though...
