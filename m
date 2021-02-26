From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client: segfault on startup
Date: Fri, 26 Feb 2021 14:37:32 +0000
Message-ID: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`nextcloud-client` segfaults on startup for me. I bisected and the commit before 4515dfb6a23192d19b0eedd8564c888ce2474cfc (3.0.3 -> 3.1.3) works, 3.1.3 doesn't.

The logs show:

```
2021-02-26 15:37:01:043 [ info nextcloud.gui.application ]:	"################## Nextcloud locale:[en_US] ui_lang:[] version:[3.1.3git] os:[NixOS 21.03 (Okapi)]"
2021-02-26 15:37:01:043 [ info nextcloud.gui.application ]:	Using "en_US" translation
2021-02-26 15:37:01:043 [ info nextcloud.gui.socketapi ]:	server started, listening at  "/run/user/1000/Nextcloud/socket"
2021-02-26 15:37:01:043 [ info nextcloud.gui.folder.manager ]:	setting remote poll timer interval to 30000 msec
2021-02-26 15:37:01:081 [ info nextcloud.gui.account.manager ]:	Account for QUrl("https://cloud.redacted") using auth type "webf
low"
2021-02-26 15:37:01:081 [ info nextcloud.sync.credentials.webflow ]:	Get QNAM
2021-02-26 15:37:01:082 [ debug nextcloud.gui.activity ]	[ OCC::User::setNotificationRefreshInterval ]:	Starting Notification refresh timer with  300  sec interval
2021-02-26 15:37:01:093 [ info nextcloud.gui.folder.manager ]:	Setup folders from settings file
2021-02-26 15:37:01:093 [ debug nextcloud.gui.folder ]	[ OCC::Folder::checkLocalPath ]:	Checked local path ok
2021-02-26 15:37:01:093 [ info nextcloud.sync.configfile ]:	Adding user defined ignore list to csync: "/home/aengelen/.config/Nextcloud/sync-exclude.lst"
2021-02-26 15:37:01:095 [ info nextcloud.gui.folder.manager ]:	Adding folder to Folder Map  OCC::Folder(0x55ffdbdad590) "1"
2021-02-26 15:37:01:095 [ debug nextcloud.gui.folderwatcher ]	[ OCC::FolderWatcherPrivate::slotAddFolderRecursive ]:	(+) Watcher: "/home/aengelen/Nextcloud/"
2021-02-26 15:37:01:095 [ debug nextcloud.gui.folderwatcher ]	[ OCC::FolderWatcherPrivate::slotAddFolderRecursive ]:	   `-> and 2 subdirectories
2021-02-26 15:37:01:095 [ info nextcloud.gui.folder.manager ]:	Schedule folder  "1"  to sync!
2021-02-26 15:37:01:095 [ info nextcloud.gui.folder.manager ]:	Folder is not ready to sync, not scheduled!
2021-02-26 15:37:01:095 [ info nextcloud.gui.application ]:	Sync state changed for folder  "https://cloud.redacted/remote.php/webdav/" :  "Not yet Started"
2021-02-26 15:37:01:095 [ info nextcloud.sync.clientproxy ]:	Set proxy configuration to use the preferred system proxy for http tcp connections
```

the backtrace isn't super informative:

```
Thread 13 "QQmlThread" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fffb67fc640 (LWP 17711)]
0x00007fffef637590 in QQmlType::QQmlType(QQmlType const&) ()
   from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
(gdb) where
#0  0x00007fffef637590 in QQmlType::QQmlType(QQmlType const&) ()
   from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#1  0x00007fffef699ded in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#2  0x00007fffef69bf74 in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#3  0x00007fffef69c319 in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#4  0x00007fffef69c319 in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#5  0x00007fffef69ce25 in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#6  0x00007fffef69869f in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#7  0x00007fffef5efef5 in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#8  0x00007fffef5f65de in ?? () from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
#9  0x00007fffef5e5535 in QQmlDataBlob::tryDone() ()
   from /nix/store/yk618x65v4652d2mq2ssh5jxy6xc6zrf-qtdeclarative-5.15.2/lib/libQt5Qml.so.5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114468
