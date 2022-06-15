From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Wed, 15 Jun 2022 00:29:01 +0000
Message-ID: <177530.c1155842365@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1155842365
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pythonPackages.sip: add patch: feat: check and generate bindings in parallel

parallel build is broken

pyqt declares the build order

```py
# PyQt6-6.3.0/project.py

        # Each set of bindings must appear after any set they depend on.
        self.bindings_factories = [QtCore, QtNetwork, QtGui, QtQml, QtWidgets,
                QtDBus, QtDesigner, QtHelp, QtOpenGL, QtOpenGLWidgets,
                # ...
```

but cmake builds the main targets in parallel, which throws random errors like

```
[ 19%] Building CXX object QtDBus/CMakeFiles/QtDBus.dir/sipQtDBusQDBusReply0100QStringList.cpp.o
/build/tmpr44l0mn6/QtOpenGL/sipQtOpenGLQOpenGLFunctions_ES2.cpp: In function ‘PyObject* meth_QOpenGLFunctions_ES2_initializeOpenGLFunctions(PyObject*, PyObject*)’:
/build/tmpr44l0mn6/QtOpenGL/sipQtOpenGLQOpenGLFunctions_ES2.cpp:40:12: error: ‘::QOpenGLFunctions_ES2’ has not been declared; did you mean ‘sipType_QOpenGLFunctions_ES2’?
    40 |          ::QOpenGLFunctions_ES2 *sipCpp;
       |            ^~~~~~~~~~~~~~~~~~~~
       |            sipType_QOpenGLFunctions_ES2
```

&rarr; missing feature in qmake2cmake
probably fails to translate qmake's `CONFIG += ordered`

```
PyQt6.pro:1 TEMPLATE = subdirs
PyQt6.pro:2 CONFIG += ordered nostrip
PyQt6.pro:3 SUBDIRS = dbus QtCore QtNetwork QtGui QtQml QtWidgets QtDBus QtOpenGL QtOpenGLWidgets QtPrintSupport QtQuick QtQuickWidgets QtSql QtSvg QtSvgWidgets QtTest QtXml QtWebChannel QtWebSockets
```

```

./CMakeLists.txt:1 cmake_minimum_required(VERSION 3.16)
./CMakeLists.txt:2 project(PyQt6 VERSION 1.0 LANGUAGES CXX)
./CMakeLists.txt:3
./CMakeLists.txt:4 set(CMAKE_INCLUDE_CURRENT_DIR ON)
...
./CMakeLists.txt:75 find_package(QT NAMES Qt5 Qt6 REQUIRED)
./CMakeLists.txt:76 find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core DBus Gui Network OpenGL OpenGLWidgets PrintSupport Qml Quick QuickWidgets Sql Svg SvgWidgets Test WebChannel WebSockets Widgets Xml)
./CMakeLists.txt:77 find_package(WrapDBus1 1.2)
./CMakeLists.txt:78
./CMakeLists.txt:79 qt_standard_project_setup()
./CMakeLists.txt:80
./CMakeLists.txt:81
./CMakeLists.txt:82 add_subdirectory(dbus)
./CMakeLists.txt:83 add_subdirectory(QtCore)
./CMakeLists.txt:84 add_subdirectory(QtNetwork)
./CMakeLists.txt:85 add_subdirectory(QtGui)
./CMakeLists.txt:86 add_subdirectory(QtQml)
```

see also: [cmake: declare dependencies between subdirectories](https://gitlab.kitware.com/cmake/cmake/-/issues/23626)

> error: ‘::QOpenGLFunctions_ES2’ has not been declared

actually, that is a bug in my parallel configure and parallel codegen
configure sets `bindings['QtGui'].disabled_features = ['PyQt_OpenGL_ES2']`
so codegen should not generate the `QOpenGLFunctions_ES2` code in the first place

draft until this is stable
