From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6: fix mkspecs files for qmake
Date: Wed, 08 Feb 2023 19:42:03 +0000
Message-ID: <214943.c1423145263@nixpkgs.nixlore.dev>
In-Reply-To: <214943@nixpkgs.nixlore.dev>
References: <214943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214943#issuecomment-1423145263
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quickfix:

> sudo mv -v /nix/store/yi7029nmxdfp5vhhl7i71ig18fy2ar54-qtbase-6.4.2-dev/mkspecs/features/qt.prf{.bak,}

qt.prf is disabled because

> moveQmakeMkspecsFiles: missing tool: /nix/store/yi7029nmxdfp5vhhl7i71ig18fy2ar54-qtbase-6.4.2-dev/libexec/qmlimports
canner
> moveQmakeMkspecsFiles: disabling mkspecs file: /nix/store/yi7029nmxdfp5vhhl7i71ig18fy2ar54-qtbase-6.4.2-dev/mkspecs/features/qt.prf

this should be in qt6.qtdeclarative ...
```
# static builds: link qml import plugins into the target.
contains(all_qt_module_deps, qml): \
        qtConfig(static):import_plugins:!host_build:!no_import_scan {
    exists(/nix/store/yxd1c89dk9vqbs0502z9587bp4k5mxy0-qtbase-6.4.2/lib/qt-6/qml): \
        QMLPATHS *= /nix/store/yxd1c89dk9vqbs0502z9587bp4k5mxy0-qtbase-6.4.2/lib/qt-6/qml

    # run qmlimportscanner
    qtPrepareLibExecTool(QMLIMPORTSCANNER, qmlimportscanner, , system)
```
all disabled files in qtbase.dev
```
( cd /nix/store/yi7029nmxdfp5vhhl7i71ig18fy2ar54-qtbase-6.4.2-dev/mkspecs/features/ && ls *.bak ) | cat

lrelease.prf.bak
qgltf.prf.bak
qml_plugin.prf.bak
qmltestcase.prf.bak
qt_docs.prf.bak
qt_module_headers.prf.bak
wayland-scanner.prf.bak
```
worst case: all these files break in some edgecase

hmm

maybe use something similar to `command -v`
but instead of $PATH look only in $QMAKEPATH + /bin or /libexec

pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
```sh
    qmakePathHook() {
        # Skip this path if we have seen it before.
        # MUST use 'if' because 'qmakePathSeen[$]' may be unset.
        if [ -n "${qmakePathSeen[$1]-}" ]; then return; fi
        qmakePathSeen[$1]=1
        if [ -d "$1/mkspecs" ]; then
            QMAKEMODULES="${QMAKEMODULES}${QMAKEMODULES:+:}/mkspecs"
            QMAKEPATH="${QMAKEPATH}${QMAKEPATH:+:}$1"
        fi
    }
```
so we need to make sure that all qtModule's have mkspecs/ (also empty folder)

for every missing tool in qtbase:
patch the qtPrepareTool call so it calls something like
${qtbase.dev}/bin/.findQtTool

.findQtTool looks something like
```sh
#!/bin/sh

tool_name=$1
tool_dir=$1 # bin or libexec

while IFS=: read path
do
  tool_file=$path/$tool_dir/$tool_name
  if [ -e $tool_file ]; then
    echo $tool_file
    exit
  fi
done <<< "$QMAKEPATH"

exit 1
```
will continue tomorrow
