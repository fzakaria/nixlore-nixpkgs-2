From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.pyside6
Date: Fri, 06 Oct 2023 13:59:28 +0000
Message-ID: <259384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259384
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python3Packages.pyside6*

### Build log

```
FAILED: PySide6/QtCore/CMakeFiles/QtCore.dir/PySide6/QtCore/qtcore_module_wrapper.cpp.o
/nix/store/18bs92p6yf6w2wwxhbplgx02y6anq092-gcc-wrapper-12.3.0/bin/g++ -DNDEBUG -DPy_LIMITED_API=0x03060000 -DQT_CORE_LIB -DQT_LEAN_HEADERS=1 -DQT_NO_DEBUG -DQtCore_EXPORTS -I/build/py>
In file included from /build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp:58:
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp: In function 'PyObject* SbkQtCoreModule_qCCritical(PyObject*, PyO>
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp:986:13: error: 'category' cannot be used as a function
  986 |             qCCritical(*category, "%s", cppArg1);
      |             ^
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp: In function 'PyObject* SbkQtCoreModule_qCDebug(PyObject*, PyObje>
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp:1046:13: error: 'category' cannot be used as a function
 1046 |             qCDebug(*category, "%s", cppArg1);
      |             ^
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp: In function 'PyObject* SbkQtCoreModule_qCInfo(PyObject*, PyObjec>
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp:1106:13: error: 'category' cannot be used as a function
 1106 |             qCInfo(*category, "%s", cppArg1);
      |             ^
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp: In function 'PyObject* SbkQtCoreModule_qCWarning(PyObject*, PyOb>
/build/pyside-setup-everywhere-src-6.5.2/sources/pyside6/build/PySide6/QtCore/PySide6/QtCore/qtcore_module_wrapper.cpp:1166:13: error: 'category' cannot be used as a function
 1166 |             qCWarning(*category, "%s", cppArg1);
      |             ^
[240/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qdnstextrecord_wrapper.cpp.o
[241/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qabstractsocket_wrapper.cpp.o
[242/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qdnslookup_wrapper.cpp.o
[243/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qhttppart_wrapper.cpp.o
[244/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qhstspolicy_wrapper.cpp.o
[245/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qhttpmultipart_wrapper.cpp.o
[246/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qhostinfo_wrapper.cpp.o
[247/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qhostaddress_wrapper.cpp.o
[248/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qhttp2configuration_wrapper.cpp.o
[249/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qnetworkaddressentry_wrapper.cpp.o
[250/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qlocalserver_wrapper.cpp.o
[251/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qlocalsocket_wrapper.cpp.o
[252/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qnetworkaccessmanager_wrapper.cpp.o
[253/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qipv6address_wrapper.cpp.o
[254/1722] Building CXX object PySide6/QtNetwork/CMakeFiles/QtNetwork.dir/PySide6/QtNetwork/qnetworkcachemetadata_wrapper.cpp.o
ninja: build stopped: subcommand failed.
```

### Additional context

Guessing it is a dependency update as package wasn't touched in a month and building before.

### Notify maintainers

@gebner @Enzime

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231004.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/4ck3jdql0k05cx73480gn38ly2miljpn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259384
