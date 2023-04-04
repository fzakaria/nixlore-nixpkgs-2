From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Tue, 04 Apr 2023 12:49:02 +0000
Message-ID: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

As seen in https://github.com/NixOS/nixpkgs/pull/222273, https://github.com/NixOS/nixpkgs/pull/178440 introduced a regression:
```console
❯ nix-shell torch-shell.nix --command "python torch-compile-tutorial-01.py"
ImportError: /nix/store/chzf3k3s07wd9i7xgzg6ha667bjhpc51-cudatoolkit-11.7.0/host-linux-x64/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/q9vc4bbnpyswkl8scxaqgjlxpsh9ncb6-python3.10-torch-2.0.0/lib/python3.10/site-packages/torch/lib/libtorch_python.so)
```
I guess the hotfix is to either remove it or to replace it with a symlink to our own libstdc++

Note that we had not noticed this issue during initial review of https://github.com/NixOS/nixpkgs/pull/178440 long time before the gcc11->gcc12 update: this must be because the libstdc++ shipped by cudatoolkit was actually compatible with pytorch we were building back then

An `ls` reveals there are many more dependencies in `cudatoolkit` that could have been symlinks to nix store paths, which probably would have been less dangerous:
```console
❯ ls /nix/store/chzf3k3s07wd9i7xgzg6ha667bjhpc51-cudatoolkit-11.7.0/host-linux-x64/
CrashReporter                       libGenericHierarchy.so         libQt5MultimediaWidgets.so.5  libssl.so
ImportNvtxt                         libGpuInfo.so                  libQt5Network.so.5            libssl.so.1.1
libAgentAPI.so                      libGpuTraits.so                libQt5OpenGL.so.5             libstdc++.so.6
libAnalysisData.so                  libicudata.so.56               libQt5Positioning.so.5        libStreamSections.so
libAnalysisProto.so                 libicui18n.so.56               libQt5PrintSupport.so.5       libSymbolAnalyzerLight.so
libAnalysis.so                      libicuuc.so.56                 libQt5QmlModels.so.5          libSymbolDemangler.so
libAppLibInterfaces.so              libInjectionCommunicator.so    libQt5Qml.so.5                libTimelineAssert.so
libAppLib.so                        libInterfaceData.so            libQt5QuickParticles.so.5     libTimelineCommon.so
libAssert.so                        libInterfaceSharedBase.so      libQt5Quick.so.5              libTimelineUIUtils.so
libboost_atomic.so.1.70.0           libInterfaceSharedCore.so      libQt5QuickTest.so.5          libTimelineWidget.so
libboost_chrono.so.1.70.0           libInterfaceSharedLoggers.so   libQt5QuickWidgets.so.5       libz.so
libboost_container.so.1.70.0        libInterfaceShared.so          libQt5Script.so.5             libz.so.1.2.7
libboost_date_time.so.1.70.0        libLinuxPerf.so                libQt5ScriptTools.so.5        Mesa
libboost_filesystem.so.1.70.0       libnvlog.so                    libQt5Sensors.so.5            nsys-ui
libboost_iostreams.so.1.70.0        libNvQtGui.so                  libQt5Sql.so.5                nsys-ui.bin
libboost_program_options.so.1.70.0  libpapi.so.5                   libQt5Svg.so.5                nsys-ui.desktop.template
libboost_python35.so.1.70.0         libpfm.so.4                    libQt5Test.so.5               nsys-ui.png
libboost_regex.so.1.70.0            libProcessLauncher.so          libQt5WaylandClient.so.5      NVIDIA_SLA.pdf
libboost_serialization.so.1.70.0    libProtobufCommClient.so       libQt5WaylandCompositor.so.5  nvlog.config.template
libboost_system.so.1.70.0           libProtobufCommProto.so        libQt5WebChannel.so.5         Plugins
libboost_thread.so.1.70.0           libProtobufComm.so             libQt5WebEngineCore.so.5      python
libboost_timer.so.1.70.0            libprotobuf-shared.so          libQt5WebEngine.so.5          QdstrmImporter
libCommonProtoServices.so           libQt5Charts.so.5              libQt5WebEngineWidgets.so.5   reports
libCommonProtoStreamSections.so     libQt5Concurrent.so.5          libQt5Widgets.so.5            ResolveSymbols
libCore.so                          libQt5Core.so.5                libQt5X11Extras.so.5          resources
libcrypto.so                        libQt5DBus.so.5                libQt5XcbQpa.so.5             rules
libcrypto.so.1.1                    libQt5DesignerComponents.so.5  libQt5XmlPatterns.so.5        Scripts
libCudaDrvApiWrapper.so             libQt5Designer.so.5            libQt5Xml.so.5                sqlite3
libDevicePropertyProto.so           libQt5Gui.so.5                 libQtPropertyBrowser.so       translations
libDeviceProperty.so                libQt5Help.so.5                libsqlite3-shared.so
libexec                             libQt5MultimediaQuick.so.5     libSshClient.so
libexporter.so                      libQt5Multimedia.so.5          libssh.so
```
EDIT 2023-04-06: As a matter of fact it's very likely that they all can be removed: they're probably used by the profiling tools through `$ORIGIN`, and I would bet that we already replace `$ORIGIN` with the paths to respective nixpkgs packages

### Notify maintainers

CC @NixOS/cuda-maintainers

### Expected response

The barest minimum  is that we fix the libstdc++ error

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224646
