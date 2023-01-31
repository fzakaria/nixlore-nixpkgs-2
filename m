From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puddletag fails to run
Date: Tue, 31 Jan 2023 17:11:56 +0000
Message-ID: <212738.c1410761903@nixpkgs.nixlore.dev>
In-Reply-To: <212738@nixpkgs.nixlore.dev>
References: <212738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212738#issuecomment-1410761903
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for looking into this! I could not test the PR directly because the review process starts to build Python Pandas an whatnot. However, I could start `puddletag` using the fix of @tejing1. Some remarks:

The `puddletag` wrapper without the fix is:
```bash
#! /nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash -e
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/41yj61kv18cpx7rh4gbrzankxb0r1xd2-python3.10-PyQt5-5.15.7/bin'':'/':'}
PATH='/nix/store/41yj61kv18cpx7rh4gbrzankxb0r1xd2-python3.10-PyQt5-5.15.7/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/8f3z0gfzckvz9ry8zjqrk0n8ww7pvd6r-qtdeclarative-5.15.8-bin/bin'':'/':'}
PATH='/nix/store/8f3z0gfzckvz9ry8zjqrk0n8ww7pvd6r-qtdeclarative-5.15.8-bin/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/ly0fa35r8iwlp2fzifwx6hqqrsh6il95-python3.10-charset-normalizer-3.0.1/bin'':'/':'}
PATH='/nix/store/ly0fa35r8iwlp2fzifwx6hqqrsh6il95-python3.10-charset-normalizer-3.0.1/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/c3b90b6z9vrffjqabzc03ynmnk8zgidx-python3.10-mutagen-1.46.0/bin'':'/':'}
PATH='/nix/store/c3b90b6z9vrffjqabzc03ynmnk8zgidx-python3.10-mutagen-1.46.0/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/jirzlk538n9bbbwp54rd9wcsb8nf3rf0-python3.10-numpy-1.23.5/bin'':'/':'}
PATH='/nix/store/jirzlk538n9bbbwp54rd9wcsb8nf3rf0-python3.10-numpy-1.23.5/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/jdl88wn1z9s87as4qq75wqv22swba3xf-puddletag-2.2.0/bin'':'/':'}
PATH='/nix/store/jdl88wn1z9s87as4qq75wqv22swba3xf-puddletag-2.2.0/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
PATH=${PATH:+':'$PATH':'}
PATH=${PATH/':''/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/bin'':'/':'}
PATH='/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/bin'$PATH
PATH=${PATH#':'}
PATH=${PATH%':'}
export PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/jdl88wn1z9s87as4qq75wqv22swba3xf-puddletag-2.2.0/bin/.puddletag-wrapped"  "$@"
```
The file with the fix (adding the Qt wrapper line):
```bash
#! /nix/store/pj1hnyxhcsw1krmhnbb9rjvqssbzliw8-bash-5.2-p15/bin/bash -e
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/irnsm3y5mljd3z7v8sqlbc3vvgjkimz5-qtbase-5.15.8-bin/lib/qt->
QT_PLUGIN_PATH='/nix/store/irnsm3y5mljd3z7v8sqlbc3vvgjkimz5-qtbase-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_P>
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/0vm1m2i3fp1143m2rv8vmrz5blni2imb-qtsvg-5.15.8-bin/lib/qt-5>
QT_PLUGIN_PATH='/nix/store/0vm1m2i3fp1143m2rv8vmrz5blni2imb-qtsvg-5.15.8-bin/lib/qt-5.15.8/plugins'$QT_PL>
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/8f3z0gfzckvz9ry8zjqrk0n8ww7pvd6r-qtdeclarative-5.15.8-bin/>
QT_PLUGIN_PATH='/nix/store/8f3z0gfzckvz9ry8zjqrk0n8ww7pvd6r-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/plugin>
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH:+':'$QML2_IMPORT_PATH':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/8f3z0gfzckvz9ry8zjqrk0n8ww7pvd6r-qtdeclarative-5.15.8->
QML2_IMPORT_PATH='/nix/store/8f3z0gfzckvz9ry8zjqrk0n8ww7pvd6r-qtdeclarative-5.15.8-bin/lib/qt-5.15.8/qml'>
QML2_IMPORT_PATH=${QML2_IMPORT_PATH#':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH%':'}
export QML2_IMPORT_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH:+':'$QML2_IMPORT_PATH':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/s08ykifcnar6n0qpdh26yc2dya4qhmvz-qtquickcontrols-5.15.>
QML2_IMPORT_PATH='/nix/store/s08ykifcnar6n0qpdh26yc2dya4qhmvz-qtquickcontrols-5.15.8/lib/qt-5.15.8/qml'$Q>
QML2_IMPORT_PATH=${QML2_IMPORT_PATH#':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH%':'}
export QML2_IMPORT_PATH
QT_PLUGIN_PATH=${QT_PLUGIN_PATH:+':'$QT_PLUGIN_PATH':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH/':''/nix/store/k7s7r94k22l9br1xzdxnj1ii731qlfww-qtwayland-5.15.8-bin/lib/>
QT_PLUGIN_PATH='/nix/store/k7s7r94k22l9br1xzdxnj1ii731qlfww-qtwayland-5.15.8-bin/lib/qt-5.15.8/plugins'$Q>
QT_PLUGIN_PATH=${QT_PLUGIN_PATH#':'}
QT_PLUGIN_PATH=${QT_PLUGIN_PATH%':'}
export QT_PLUGIN_PATH
QML2_IMPORT_PATH=${QML2_IMPORT_PATH:+':'$QML2_IMPORT_PATH':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH/':''/nix/store/k7s7r94k22l9br1xzdxnj1ii731qlfww-qtwayland-5.15.8-bin/>
QML2_IMPORT_PATH='/nix/store/k7s7r94k22l9br1xzdxnj1ii731qlfww-qtwayland-5.15.8-bin/lib/qt-5.15.8/qml'$QML>
QML2_IMPORT_PATH=${QML2_IMPORT_PATH#':'}
QML2_IMPORT_PATH=${QML2_IMPORT_PATH%':'}
export QML2_IMPORT_PATH
XDG_DATA_DIRS=${XDG_DATA_DIRS:+':'$XDG_DATA_DIRS':'}
XDG_DATA_DIRS=${XDG_DATA_DIRS/':''/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/share'':'/'>
XDG_DATA_DIRS='/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/share'$XDG_DATA_DIRS
XDG_DATA_DIRS=${XDG_DATA_DIRS#':'}
XDG_DATA_DIRS=${XDG_DATA_DIRS%':'}
export XDG_DATA_DIRS
exec -a "$0" "/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/bin/.puddletag-wrapped"  "$@"
```
So there is a substantial difference, and wrapping doesn't seem to work properly without the extra line, even though it should work.

Further, when opening `puddletag` on `nixpkgs-unstable` using the fix, the program crashes when clicking `Help -> About puddletag` with the following error:
```
puddletag Version: 2.2.0
Locale: en_US
Traceback (most recent call last):
  File "/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/lib/python3.10/site-packages/puddlestuff/mainwin/funcs.py", line 493, in show_about
    win = about.AboutPuddletag(parent)
  File "/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/lib/python3.10/site-packages/puddlestuff/about.py", line 97, in __init__
    ['%s: %s' % (lib, version) for (lib, version) in versions().items()]
  File "/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/lib/python3.10/site-packages/puddlestuff/about.py", line 67, in versions
    'Chromaprint': get_module_version('chromaprint'),
  File "/nix/store/av11brm0kvh2aiasaga4jd077p69xv75-puddletag-2.2.0/lib/python3.10/site-packages/puddlestuff/about.py", line 50, in get_module_version
    module = import_module(module_name)
  File "/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/lib/python3.10/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 883, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/hn3l9hgbh202vs0h3mi993zv0k6l1bbh-python3.10-pyacoustid-1.2.2/lib/python3.10/site-packages/chromaprint.py", line 57, in <module>
    raise ImportError("couldn't find libchromaprint")
ImportError: couldn't find libchromaprint
Aborted (core dumped)
```
I do not think this is related to the wrapping, but it should definitely also be fixed. Somehow, `chromaprint` is not found.
