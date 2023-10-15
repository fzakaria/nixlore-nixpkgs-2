From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.lomiri-ui-toolkit: init at 1.3.5011
Date: Sun, 15 Oct 2023 10:39:23 +0000
Message-ID: <241717.rc1359851435@nixpkgs.nixlore.dev>
In-Reply-To: <241717.rc1359749582@nixpkgs.nixlore.dev>
References: <241717@nixpkgs.nixlore.dev> <241717.rc1359749582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241717#discussion_r1359851435
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
> @@ -0,0 +1,337 @@
> [...]
> +      "tst_toggles.13.qml"
> +
> +      # SignalSpy on QML shader compilers are failing for unknown reasons
> +      "tst_icon.11.qml"
> +      "tst_icon.13.qml"
> +    ]}; do
> +      find tests/unit -name $badQmlTest -delete
> +    done

For the sake of having the exact error documented somewhere:
```
Executing dbus-test-runner --task gdb -p --quiet -n inversemousearea -m 500 -p --batch -p -ex -p 'set print thread-events off' -p -ex -p run -p -ex -p bt -p --return-child-result -p --args -p /build/source/tests/unit/inversemousearea/inversemousearea -p -maxwarnings -p 100 -p -o -p /build/source/tests/inversemousearea.xml,xunitxml -p -o -p -,txt
[ ... ]
********* Start testing of tst_InverseMouseAreaTest *********
[ ... ]
Thread 1 "inversemouseare" received signal SIGSEGV, Segmentation fault.
0x00007ffff6177746 in QOpenGLContext::functions() const () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Gui.so.5
#0  0x00007ffff6177746 in QOpenGLContext::functions() const () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Gui.so.5
#1  0x00007ffff7d1378e in ShapeMaterial::ShapeMaterial() () from /build/source/lib/libLomiriToolkit.so.5
#2  0x00007ffff7d13a6c in ShapeNode::ShapeNode() () from /build/source/lib/libLomiriToolkit.so.5
#3  0x00007ffff7d1407f in UCLomiriShape::updatePaintNode(QSGNode*, QQuickItem::UpdatePaintNodeData*) () from /build/source/lib/libLomiriToolkit.so.5
#4  0x00007ffff7273728 in QQuickWindowPrivate::updateDirtyNode(QQuickItem*) () from /nix/store/jl6ydssh76cs0bdg6wy9a9mniylacbhp-qtdeclarative-5.15.10/lib/libQt5Quick.so.5
#5  0x00007ffff7273d2b in QQuickWindowPrivate::updateDirtyNodes() () from /nix/store/jl6ydssh76cs0bdg6wy9a9mniylacbhp-qtdeclarative-5.15.10/lib/libQt5Quick.so.5
#6  0x00007ffff72758ad in QQuickWindowPrivate::syncSceneGraph() () from /nix/store/jl6ydssh76cs0bdg6wy9a9mniylacbhp-qtdeclarative-5.15.10/lib/libQt5Quick.so.5
#7  0x00007ffff722dcfb in QSGSoftwareRenderLoop::renderWindow(QQuickWindow*, bool) () from /nix/store/jl6ydssh76cs0bdg6wy9a9mniylacbhp-qtdeclarative-5.15.10/lib/libQt5Quick.so.5
#8  0x00007ffff722ec88 in QSGSoftwareRenderLoop::exposureChanged(QQuickWindow*) () from /nix/store/jl6ydssh76cs0bdg6wy9a9mniylacbhp-qtdeclarative-5.15.10/lib/libQt5Quick.so.5
#9  0x00007ffff613bd95 in QWindow::event(QEvent*) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Gui.so.5
#10 0x00007ffff697103e in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Widgets.so.5
#11 0x00007ffff54cb4b8 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Core.so.5
#12 0x00007ffff613128d in QGuiApplicationPrivate::processExposeEvent(QWindowSystemInterfacePrivate::ExposeEvent*) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Gui.so.5
#13 0x00007ffff610332c in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Gui.so.5
#14 0x00007ffff1a481fa in xcbSourceDispatch(_GSource*, int (*)(void*), void*) () from /nix/store/jldi00zd8w2nwa47r779balnbwsh5ykn-qtbase-5.15.10-bin/lib/qt-5.15.10/plugins/platforms/../../../../../7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5XcbQpa.so.5
#15 0x00007ffff77e5ead in g_main_context_dispatch () from /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib/libglib-2.0.so.0
#16 0x00007ffff77e6158 in g_main_context_iterate.constprop () from /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib/libglib-2.0.so.0
#17 0x00007ffff77e61ec in g_main_context_iteration () from /nix/store/1c6x8n47mq5rcivsp72b0dyqgjghi6yx-glib-2.76.4/lib/libglib-2.0.so.0
#18 0x00007ffff55230b6 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Core.so.5
#19 0x00007ffff54cb5f1 in QCoreApplication::processEvents(QFlags<QEventLoop::ProcessEventsFlag>, int) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Core.so.5
#20 0x00007ffff551eeb8 in QTest::qWait(int) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Core.so.5
#21 0x00000000004070b7 in QTest::mouseEvent(QTest::MouseAction, QWindow*, Qt::MouseButton, QFlags<Qt::KeyboardModifier>, QPoint, int) [clone .constprop.0] ()
#22 0x000000000040afa8 in tst_InverseMouseAreaTest::testCase_InverseMouseAreaOnTop() [clone .isra.0] ()
#23 0x00007ffff54d6a5e in QMetaMethod::invoke(QObject*, Qt::ConnectionType, QGenericReturnArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArgument, QGenericArg>
#24 0x00007ffff7639321 in QTest::TestMethods::invokeTestOnData(int) const () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Test.so.5
#25 0x00007ffff7639ecb in QTest::TestMethods::invokeTest(int, char const*, QTest::WatchDog*) const () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Test.so.5
#26 0x00007ffff763a361 in QTest::TestMethods::invokeTests(QObject*) const () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Test.so.5
#27 0x00007ffff763a832 in QTest::qRun() () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Test.so.5
#28 0x00007ffff763abdb in QTest::qExec(QObject*, int, char**) () from /nix/store/7ibaxn4ph2dd32d5wpryvr9kphf4x9ly-qtbase-5.15.10/lib/libQt5Test.so.5
#29 0x0000000000406863 in main ()
Exited with status 65280
```
```
Executing dbus-test-runner --task gdb -p --quiet -n tst_icon.11.qml -m 500 -p --batch -p -ex -p 'set print thread-events off' -p -ex -p run -p -ex -p bt -p --return-child-result -p --args -p /build/source/tests/unit/visual/visual -p -input -p /build/source/tests/unit/visual/tst_icon.11.qml -p -maxwarnings -p 100 -p -o -p /build/source/tests/tst_icon.11.qml.xml,xunitxml -p -o -p -,txt
[ ... ]
********* Start testing of components *********
[ ... ]
FAIL!  : components::Icon::test_keyColor() 'wait for signal onStatusChanged' returned FALSE. ()
   Loc: [/build/source/tests/unit/visual/tst_icon.11.qml(125)]
```
