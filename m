From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthingtray: error loading plasmoid's QML
Date: Wed, 23 Aug 2023 10:04:20 +0000
Message-ID: <199596.c1689671440@nixpkgs.nixlore.dev>
In-Reply-To: <199596@nixpkgs.nixlore.dev>
References: <199596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199596#issuecomment-1689671440
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what more could I do here.. I will report here after @Martchus comment that there are no much differences between the files installed by our package and what should be installed:

`diff our-list.txt upstream-list.txt`
```diff
4d3
< result/bin/.syncthingctl-wrapped
6d4
< result/bin/.syncthingtray-wrapped
13d10
< result/include/syncthingconnector/syncthingconnectionenums.h
52d48
< result/include/syncthingwidgets/settings/wizardenums.h
60,61c56,57
< result/lib/libsyncthingconnector.so.1.4.5
< result/lib/libsyncthingconnector.so.8
---
> result/lib/libsyncthingconnector.so.1.3.1
> result/lib/libsyncthingconnector.so.4
63,64c59,60
< result/lib/libsyncthingmodel.so.1.4.5
< result/lib/libsyncthingmodel.so.8
---
> result/lib/libsyncthingmodel.so.1.3.1
> result/lib/libsyncthingmodel.so.4
66,67c62,63
< result/lib/libsyncthingwidgets.so.1.4.5
< result/lib/libsyncthingwidgets.so.8
---
> result/lib/libsyncthingwidgets.so.1.3.1
> result/lib/libsyncthingwidgets.so.4
74,79c70,75
< result/lib/qt-5.15.10
< result/lib/qt-5.15.10/plugins
< result/lib/qt-5.15.10/plugins/libsyncthingfileitemaction.so
< result/lib/qt-5.15.10/plugins/plasma
< result/lib/qt-5.15.10/plugins/plasma/applets
< result/lib/qt-5.15.10/plugins/plasma/applets/libsyncthingplasmoid.so
---
> result/lib/qt
> result/lib/qt/plugins
> result/lib/qt/plugins/libsyncthingfileitemaction.so
> result/lib/qt/plugins/plasma
> result/lib/qt/plugins/plasma/applets
> result/lib/qt/plugins/plasma/applets/libsyncthingplasmoid.so
130,134d125
< result/share/syncthingconnector/translations
< result/share/syncthingconnector/translations/syncthingconnector_cs_CZ.qm
< result/share/syncthingconnector/translations/syncthingconnector_de_DE.qm
< result/share/syncthingconnector/translations/syncthingconnector_en_US.qm
< result/share/syncthingconnector/translations/syncthingconnector_zh_CN.qm
141,145d131
< result/share/syncthingfileitemaction/translations
< result/share/syncthingfileitemaction/translations/syncthingfileitemaction_cs_CZ.qm
< result/share/syncthingfileitemaction/translations/syncthingfileitemaction_de_DE.qm
< result/share/syncthingfileitemaction/translations/syncthingfileitemaction_en_US.qm
< result/share/syncthingfileitemaction/translations/syncthingfileitemaction_zh_CN.qm
152,156d137
< result/share/syncthingmodel/translations
< result/share/syncthingmodel/translations/syncthingmodel_cs_CZ.qm
< result/share/syncthingmodel/translations/syncthingmodel_de_DE.qm
< result/share/syncthingmodel/translations/syncthingmodel_en_US.qm
< result/share/syncthingmodel/translations/syncthingmodel_zh_CN.qm
163,171d143
< result/share/syncthingplasmoid/translations
< result/share/syncthingplasmoid/translations/syncthingplasmoid_de_DE.qm
< result/share/syncthingplasmoid/translations/syncthingplasmoid_en_US.qm
< result/share/syncthingtray
< result/share/syncthingtray/translations
< result/share/syncthingtray/translations/syncthingtray_cs_CZ.qm
< result/share/syncthingtray/translations/syncthingtray_de_DE.qm
< result/share/syncthingtray/translations/syncthingtray_en_US.qm
< result/share/syncthingtray/translations/syncthingtray_zh_CN.qm
178,182d149
< result/share/syncthingwidgets/translations
< result/share/syncthingwidgets/translations/syncthingwidgets_cs_CZ.qm
< result/share/syncthingwidgets/translations/syncthingwidgets_de_DE.qm
< result/share/syncthingwidgets/translations/syncthingwidgets_en_US.qm
< result/share/syncthingwidgets/translations/syncthingwidgets_zh_CN.qm
```
