From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qtbase: qmake looking for lrelease in wrong package
Date: Mon, 06 Feb 2023 08:17:26 +0000
Message-ID: <214765.c1418679801@nixpkgs.nixlore.dev>
In-Reply-To: <214765@nixpkgs.nixlore.dev>
References: <214765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214765#issuecomment-1418679801
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> patch `mkspecs/features/lrelease.prf`

yes. move it to `qttools.dev` and patch the `instloc`

the only question is, how do we move it from qtbase to qttools.
for example, first move it to
`${qtbase.dev}/mkspecs/features/lrelease.prf.bak` then copy it to
`${qttools.dev}/mkspecs/features/lrelease.prf` where we patch it

> patch qtPrepareTool to locate binaries in PATH

no, this breaks the build-system in edge cases ...
it defeats the whole purpose of having mkspecs files
or the purpose of nix ("use multiple versions of packages")

> introducing `QMAKE_LRELEASE`

its a workaround, which should be removed in other packages like `lumina`

> patch the `instloc`

simple as
```diff
--- /a/nix/store/gskwk8h8rirfq27hmmm4963aillnziv4-qtbase-6.4.2-dev/mkspecs/features/lrelease.prf        1970-01-01 01:00:01.000000000 +0100
+++ /b/nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/mkspecs/features/lrelease.prf       2023-02-06 07:58:22.619611737 +0100
@@ -7,7 +7,7 @@
 # Otherwise, the .qm files are available in the build directory in LRELEASE_DIR.
 # They can also be automatically installed by setting QM_FILES_INSTALL_PATH.
 
-qtPrepareTool(QMAKE_LRELEASE, lrelease)
+qtPrepareTool(QMAKE_LRELEASE, lrelease, , , /nix/store/v9lkwz407hsqskxcraz6qafblb0vwwv2-qttools-6.4.2-dev/bin)
 
 isEmpty(LRELEASE_DIR): LRELEASE_DIR = .qm
 isEmpty(QM_FILES_RESOURCE_PREFIX): QM_FILES_RESOURCE_PREFIX = i18n
```
so no need to patch `defineTest(qtPrepareTool) {`
in `qtbase-dev/mkspecs/features/qt_functions.prf`

parsing tools for automatic patching:
qtbase-dev/mkspecs/features/qt_functions.prf
&rarr; look for instloc. used in `qtPrepareTool` and `qtPrepareLibExecTool`

`grep -r -h -o -E 'qtPrepareTool\([A-Z]+.*$' qtbase-dev/mkspecs/features/`
```
qtPrepareTool(ANDROIDDEPLOYQT, androiddeployqt)
qtPrepareTool(QMAKE_QGLTF, qgltf)
qtPrepareTool(QMLPLUGINDUMP, $$qmlplugindump)
qtPrepareTool(QMAKE_QMLTESTRUNNER, qmltestrunner)
qtPrepareTool(QDOC, qdoc)
qtPrepareTool(QMAKE_QDBUSXML2CPP, qdbusxml2cpp)
qtPrepareTool(QMAKE_IDC, idc)
qtPrepareTool(QMAKE_DUMPCPP, dumpcpp)
qtPrepareTool(QMAKE_WINDEPLOYQT, windeployqt)
qtPrepareTool(ANDROIDTESTRUNNER, androidtestrunner)
qtPrepareTool(ANDROIDDEPLOYQT, androiddeployqt)
```
`grep -r -h -o -E 'qtPrepareLibExecTool\([A-Z]+.*$' qtbase-dev/mkspecs/features/`
```
qtPrepareLibExecTool(MOC_COLLECT_JSON, moc)
qtPrepareLibExecTool(QHELPGENERATOR, qhelpgenerator)
qtPrepareLibExecTool(QTATTRIBUTIONSSCANNER, qtattributionsscanner)
qtPrepareLibExecTool(QMAKE_RCC, rcc, _DEP)
qtPrepareLibExecTool(QMLIMPORTSCANNER, qmlimportscanner, , system)
qtPrepareLibExecTool(QMAKE_SYNCQT, syncqt, , system)
qtPrepareLibExecTool(QMAKE_QTWAYLANDSCANNER, qtwaylandscanner)
qtPrepareLibExecTool(QMAKE_MOC, moc)
qtPrepareLibExecTool(QMAKE_QLALR, qlalr)
qtPrepareLibExecTool(QMAKE_UIC, uic, _DEP)
qtPrepareLibExecTool(QMAKE_TRACEGEN, tracegen)
```
> `qtPrepareTool(QMLPLUGINDUMP, $$qmlplugindump)`
```
    qmlplugindump = qmlplugindump
    qtPrepareTool(QMLPLUGINDUMP, $$qmlplugindump)
```
so ... in qtbase postInstall
```sh
disableBrokenMkspecsFiles() {
  # check if a tool is installed in the expected location
  # if the tool is not installed, disable the mkspecs file
  # by moving it to *.bak
  local funcname_expected=$1
  local instloc_expected=$2
  local mkspecs_dir=$dev/mkspecs/features/
  while IFS=, read -r mkspecs_file funcname variable \
      default_tool suffix prepare instloc; do
    # debug
    #echo mkspecs_file=$mkspecs_file; echo funcname=$funcname
    #echo variable=$variable; echo default_tool=$default_tool
    #echo suffix=$suffix; echo prepare=$prepare; echo instloc=$instloc
    #echo tool_file=$instloc_expected/$default_tool
    # fix: $$qmlplugindump -> qmlplugindump
    if [[ ${default_tool:0:2} == '$$' ]]
      then default_tool=${default_tool:2}; fi
    local tool_file=$instloc_expected/$default_tool
    if ! [ -e $tool_file ]; then
      # tool is not installed in instloc_expected
      echo missing tool: $tool_file
      if [ -e $mkspecs_file ]; then
        # move the mkspecs file to *.bak
        echo disabling mkspecs file: $mkspecs_file
        #echo mv $mkspecs_file{,.bak} # debug
        #mv $mkspecs_file{,.bak} # TODO restore
      fi
    fi
  done < <(
    grep -r -o -E $funcname_expected'\([A-Z]+.*$' $mkspecs_dir |
    sed -E -e 's/\)$//' -e 's/, /,/g' -e 's/[:(]/,/g'
  )
}
```
`disableBrokenMkspecsFiles qtPrepareTool $dev/bin`
```
disabling mkspecs file: qtbase-dev/mkspecs/features/qgltf.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/qml_plugin.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/qmltestcase.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/qt_docs.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/lrelease.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/win32/idcidl.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/win32/dumpcpp.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/win32/windeployqt.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/lrelease.prf.bak
```
`disableBrokenMkspecsFiles qtPrepareLibExecTool $dev/libexec`
```
disabling mkspecs file: qtbase-dev/mkspecs/features/qt_docs.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/qt.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/qt_module_headers.prf
disabling mkspecs file: qtbase-dev/mkspecs/features/wayland-scanner.prf
```
