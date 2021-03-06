From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PyICU breaks gramps build
Date: Sat, 06 Mar 2021 22:41:49 +0000
Message-ID: <115294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115294
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Trying to build gramps and it fails to build PyICU

I'm not too familiar with python, the nix python architecture, or PyICU so I'm not sure where to start fixing this tbh

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build -A gramps
2. error

  -- Logs --
```bash
λ nix-build -A gramps
these 2 derivations will be built:
  /nix/store/68xzqx8bpm6ch1jb3jwb4dpdv7y1if1c-python3.8-PyICU-2.3.1.drv
  /nix/store/qbk6x8myz20g7apgd9sg4xyrjf4fxs2z-gramps-5.1.3.drv
building '/nix/store/68xzqx8bpm6ch1jb3jwb4dpdv7y1if1c-python3.8-PyICU-2.3.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
Using setuptoolsCheckPhase
unpacking sources
unpacking source archive /nix/store/ssj785x4awzzc4csi7wgps9d58pwsljx-PyICU-2.3.1.tar.gz
source root is PyICU-2.3.1
setting SOURCE_DATE_EPOCH to timestamp 1556406593 of file PyICU-2.3.1/setup.cfg
patching sources
applying patch /nix/store/qz0qmf2gr3vbx8pwli1fvdvxbm289gdl-icu_test.patch
patching file test/test_Script.py
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
(running 'icu-config --version')

Building PyICU 2.3.1 for ICU 68.2

(running 'icu-config --cxxflags --cppflags')
Adding CFLAGS="-std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include" from /nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/bin/icu-config
(running 'icu-config --ldflags')
Adding LFLAGS="-L/nix/store/hs1zphws1iyddrvfyqs7qj9qw6qqs0mc-icu4c-68.2/lib -licui18n -licuuc -licudata" from /nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/bin/icu-config
running bdist_wheel
running build
running build_py
creating build
creating build/lib.linux-x86_64-3.8
copying PyICU.py -> build/lib.linux-x86_64-3.8
creating build/lib.linux-x86_64-3.8/icu
copying icu/__init__.py -> build/lib.linux-x86_64-3.8/icu
running build_ext
building '_icu' extension
creating build/temp.linux-x86_64-3.8
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c _icu.cpp -o build/temp.linux-x86_64-3.8/_icu.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c bases.cpp -o build/temp.linux-x86_64-3.8/bases.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c calendar.cpp -o build/temp.linux-x86_64-3.8/calendar.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c casemap.cpp -o build/temp.linux-x86_64-3.8/casemap.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c char.cpp -o build/temp.linux-x86_64-3.8/char.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c charset.cpp -o build/temp.linux-x86_64-3.8/charset.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c collator.cpp -o build/temp.linux-x86_64-3.8/collator.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c common.cpp -o build/temp.linux-x86_64-3.8/common.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c dateformat.cpp -o build/temp.linux-x86_64-3.8/dateformat.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c errors.cpp -o build/temp.linux-x86_64-3.8/errors.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c format.cpp -o build/temp.linux-x86_64-3.8/format.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c idna.cpp -o build/temp.linux-x86_64-3.8/idna.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c iterators.cpp -o build/temp.linux-x86_64-3.8/iterators.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c layoutengine.cpp -o build/temp.linux-x86_64-3.8/layoutengine.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c locale.cpp -o build/temp.linux-x86_64-3.8/locale.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/yl69v76azrz4daiqksrhb8nnmdiqdjg9-python3-3.8.8/include/python3.8 -c measureunit.cpp -o build/temp.linux-x86_64-3.8/measureunit.o -std=c++11 -I/nix/store/89f1my7szprsn9pdwr2h2ms845sxcna9-icu4c-68.2-dev/include -DPYICU_VER="2.3.1"
measureunit.cpp:440:5: error: ‘NoUnit’ does not name a type
  440 |     NoUnit *object;
      |     ^~~~~~
In file included from measureunit.cpp:29:
macros.h:187:32: error: expected primary-expression before ‘*’ token
  187 | PyObject *wrap_##name(icuClass *object, int flags)                        \
      |                                ^
measureunit.cpp:454:1: note: in expansion of macro ‘DECLARE_TYPE’
  454 | DECLARE_TYPE(NoUnit, t_nounit, MeasureUnit, NoUnit,
      | ^~~~~~~~~~~~
macros.h:187:33: error: ‘object’ was not declared in this scope; did you mean ‘_object’?
  187 | PyObject *wrap_##name(icuClass *object, int flags)                        \
      |                                 ^~~~~~
measureunit.cpp:454:1: note: in expansion of macro ‘DECLARE_TYPE’
  454 | DECLARE_TYPE(NoUnit, t_nounit, MeasureUnit, NoUnit,
      | ^~~~~~~~~~~~
macros.h:187:41: error: expected primary-expression before ‘int’
  187 | PyObject *wrap_##name(icuClass *object, int flags)                        \
      |                                         ^~~
measureunit.cpp:454:1: note: in expansion of macro ‘DECLARE_TYPE’
  454 | DECLARE_TYPE(NoUnit, t_nounit, MeasureUnit, NoUnit,
      | ^~~~~~~~~~~~
macros.h:187:50: error: expression list treated as compound expression in initializer [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  187 | PyObject *wrap_##name(icuClass *object, int flags)                        \
      |                                                  ^
measureunit.cpp:454:1: note: in expansion of macro ‘DECLARE_TYPE’
  454 | DECLARE_TYPE(NoUnit, t_nounit, MeasureUnit, NoUnit,
      | ^~~~~~~~~~~~
measureunit.cpp: In function ‘PyObject* t_nounit_base(PyTypeObject*)’:
measureunit.cpp:2075:30: error: expected primary-expression before ‘*’ token
 2075 |   return wrap_NoUnit((NoUnit *) NoUnit::base().clone(), T_OWNED);
      |                              ^
measureunit.cpp:2075:31: error: expected primary-expression before ‘)’ token
 2075 |   return wrap_NoUnit((NoUnit *) NoUnit::base().clone(), T_OWNED);
      |                               ^
measureunit.cpp:2075:64: error: ‘wrap_NoUnit’ cannot be used as a function
 2075 |   return wrap_NoUnit((NoUnit *) NoUnit::base().clone(), T_OWNED);
      |                                                                ^
measureunit.cpp: In function ‘PyObject* t_nounit_percent(PyTypeObject*)’:
measureunit.cpp:2080:32: error: expected primary-expression before ‘*’ token
 2080 |     return wrap_NoUnit((NoUnit *) NoUnit::percent().clone(), T_OWNED);
      |                                ^
measureunit.cpp:2080:33: error: expected primary-expression before ‘)’ token
 2080 |     return wrap_NoUnit((NoUnit *) NoUnit::percent().clone(), T_OWNED);
      |                                 ^
measureunit.cpp:2080:69: error: ‘wrap_NoUnit’ cannot be used as a function
 2080 |     return wrap_NoUnit((NoUnit *) NoUnit::percent().clone(), T_OWNED);
      |                                                                     ^
measureunit.cpp: In function ‘PyObject* t_nounit_permille(PyTypeObject*)’:
measureunit.cpp:2085:32: error: expected primary-expression before ‘*’ token
 2085 |     return wrap_NoUnit((NoUnit *) NoUnit::permille().clone(), T_OWNED);
      |                                ^
measureunit.cpp:2085:33: error: expected primary-expression before ‘)’ token
 2085 |     return wrap_NoUnit((NoUnit *) NoUnit::permille().clone(), T_OWNED);
      |                                 ^
measureunit.cpp:2085:70: error: ‘wrap_NoUnit’ cannot be used as a function
 2085 |     return wrap_NoUnit((NoUnit *) NoUnit::permille().clone(), T_OWNED);
      |                                                                      ^
In file included from measureunit.cpp:29:
measureunit.cpp: In function ‘void _init_measureunit(PyObject*)’:
macros.h:350:57: error: expected primary-expression before ‘)’ token
  350 |         registerType(&className##Type_, typeid(className).name());      \
      |                                                         ^
measureunit.cpp:2312:5: note: in expansion of macro ‘REGISTER_TYPE’
 2312 |     REGISTER_TYPE(NoUnit, m);
      |     ^~~~~~~~~~~~~
error: command 'gcc' failed with exit status 1
```
**Expected behavior**
Build gramps

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

gramps - @eduarrrd  @joncojonathan
PyICU - @rycee

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.2, NixOS, 21.05pre274021.d496205cf22 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"home-manager, nixos-21.05pre274021.d496205cf22, nixos-hardware"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115294
