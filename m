From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Tue, 04 Apr 2023 16:45:54 +0000
Message-ID: <224646.c1496290817@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1496290817
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering if I accidentally dropped some bash that might have been removing these libraries, but looking at a pre-merge revision, we have always had them:
```console
❯ nix build --impure --expr '(import (builtins.getFlake github:NixOS/nixpkgs/c819f0adc75eccb71d95df4bd7c23c06471ccf43) { config.cudaSupport = true; config.allowUnfree = true; }).cudaPackages.cudatoolkit'
❯ ls result/host-linux-x64/
CrashReporter                  libboost_iostreams.so.1.70.0        libDevicePropertyProto.so    libInterfaceSharedLoggers.so  libQt5Core.so.5                libQt5Qml.so.5                libQt5WebEngineCore.so.5     libstdc++.so.6             nsys-ui.png
ImportNvtxt                    libboost_program_options.so.1.70.0  libDeviceProperty.so         libInterfaceShared.so         libQt5DBus.so.5                libQt5QuickParticles.so.5     libQt5WebEngine.so.5         libStreamSections.so       NVIDIA_SLA.pdf
libAgentAPI.so                 libboost_python35.so.1.70.0         libexec                      libLinuxPerf.so               libQt5DesignerComponents.so.5  libQt5Quick.so.5              libQt5WebEngineWidgets.so.5  libSymbolAnalyzerLight.so  nvlog.config.template
libAnalysisData.so             libboost_regex.so.1.70.0            libexporter.so               libnvlog.so                   libQt5Designer.so.5            libQt5QuickTest.so.5          libQt5Widgets.so.5           libSymbolDemangler.so      Plugins
libAnalysisProto.so            libboost_serialization.so.1.70.0    libGenericHierarchy.so       libNvQtGui.so                 libQt5Gui.so.5                 libQt5QuickWidgets.so.5       libQt5X11Extras.so.5         libTimelineAssert.so       python
libAnalysis.so                 libboost_system.so.1.70.0           libGpuInfo.so                libpapi.so.5                  libQt5Help.so.5                libQt5Script.so.5             libQt5XcbQpa.so.5            libTimelineCommon.so       QdstrmImporter
libAppLibInterfaces.so         libboost_thread.so.1.70.0           libGpuTraits.so              libpfm.so.4                   libQt5MultimediaQuick.so.5     libQt5ScriptTools.so.5        libQt5XmlPatterns.so.5       libTimelineUIUtils.so      reports
libAppLib.so                   libboost_timer.so.1.70.0            libicudata.so.56             libProcessLauncher.so         libQt5Multimedia.so.5          libQt5Sensors.so.5            libQt5Xml.so.5               libTimelineWidget.so       ResolveSymbols
libAssert.so                   libCommonProtoServices.so           libicui18n.so.56             libProtobufCommClient.so      libQt5MultimediaWidgets.so.5   libQt5Sql.so.5                libQtPropertyBrowser.so      libz.so                    resources
libboost_atomic.so.1.70.0      libCommonProtoStreamSections.so     libicuuc.so.56               libProtobufCommProto.so       libQt5Network.so.5             libQt5Svg.so.5                libsqlite3-shared.so         libz.so.1.2.7              rules
libboost_chrono.so.1.70.0      libCore.so                          libInjectionCommunicator.so  libProtobufComm.so            libQt5OpenGL.so.5              libQt5Test.so.5               libSshClient.so              Mesa                       Scripts
libboost_container.so.1.70.0   libcrypto.so                        libInterfaceData.so          libprotobuf-shared.so         libQt5Positioning.so.5         libQt5WaylandClient.so.5      libssh.so                    nsys-ui                    sqlite3
libboost_date_time.so.1.70.0   libcrypto.so.1.1                    libInterfaceSharedBase.so    libQt5Charts.so.5             libQt5PrintSupport.so.5        libQt5WaylandCompositor.so.5  libssl.so                    nsys-ui.bin                translations
libboost_filesystem.so.1.70.0  libCudaDrvApiWrapper.so             libInterfaceSharedCore.so    libQt5Concurrent.so.5         libQt5QmlModels.so.5           libQt5WebChannel.so.5         libssl.so.1.1                nsys-ui.desktop.template
```
