From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Sun, 28 Feb 2021 09:38:39 +0000
Message-ID: <114468.c787423989@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-787423989
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try to move cache?

After this, nextcloud initially starts, shows a 'Log in' dialog and opens a browser window to grant the client access. After successfully granting access ("you may close this window"), it does seem to briefly connect (I see some notifications pop up), it crashes again - now with a more specific error message though:
```
$ nextcloud
2021-02-28 10:33:58:715 [ fatal default ]:	ENFORCE: "allow_failure" in file /build/source/src/common/ownsql.cpp, line 265 with message: SQLITE Prepare error
Aborted (core dumped)
```
trace:
```
0x00007fffed30733a in raise () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
(gdb) where
#0  0x00007fffed30733a in raise () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
#1  0x00007fffed2f1523 in abort () from /nix/store/3wa1xwnfv8ada1za1r8m4vmsiz1jifqq-glibc-2.32-35/lib/libc.so.6
#2  0x00007fffed8b8c2f in QMessageLogger::fatal(char const*, ...) const ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#3  0x00007fffef243f3a in OCC::SqlQuery::prepare(QByteArray const&, bool) [clone .cold] ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/nextcloud/libocsync.so.0
#4  0x00007fffef25309d in OCC::SqlQuery::initOrReset(QByteArray const&, OCC::SqlDatabase&) ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/nextcloud/libocsync.so.0
#5  0x00007fffef261f9d in OCC::SyncJournalDb::setFileRecord(OCC::SyncJournalFileRecord const&) ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/nextcloud/libocsync.so.0
#6  0x00007fffef26297b in OCC::SyncJournalDb::setFileRecordMetadata(OCC::SyncJournalFileRecord const&) ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/nextcloud/libocsync.so.0
#7  0x00007ffff7e0b2e3 in OCC::SyncEngine::treewalkFile(csync_file_stat_t*, csync_file_stat_t*, bool) ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/libnextcloudsync.so.0
#8  0x00007fffef26e217 in _csync_treewalk_visitor(csync_file_stat_t*, csync_s*, std::function<int (csync_file_stat_t*, csync_file_stat_t*)> const&) () from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/nextcloud/libocsync.so.0
#9  0x00007fffef26e5c7 in csync_walk_remote_tree(csync_s*, std::function<int (csync_file_stat_t*, csync_file_stat_t*)> const&) ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/nextcloud/libocsync.so.0
#10 0x00007ffff7e10d7d in OCC::SyncEngine::slotDiscoveryJobFinished(int) ()
   from /nix/store/l8s8lcwck0dvacvnjflvins2aa03jicr-nextcloud-client-3.1.3/lib/libnextcloudsync.so.0
#11 0x00007fffedb11d21 in QObject::event(QEvent*) ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#12 0x00007fffee66516f in QApplicationPrivate::notify_helper(QObject*, QEvent*) ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Widgets.so.5
#13 0x00007fffedae586a in QCoreApplication::notifyInternal2(QObject*, QEvent*) ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#14 0x00007fffedae8371 in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#15 0x00007fffedb3dc33 in ?? () from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#16 0x00007ffff7bf9a9b in g_main_context_dispatch ()
   from /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libglib-2.0.so.0
#17 0x00007ffff7bf9d48 in g_main_context_iterate.constprop ()
   from /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libglib-2.0.so.0
#18 0x00007ffff7bf9dff in g_main_context_iteration ()
   from /nix/store/5i172qh374nls3canh28ydniqkgliv11-glib-2.66.4/lib/libglib-2.0.so.0
#19 0x00007fffedb3d29f in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#20 0x00007fffedae41bb in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#21 0x00007fffedaec7b0 in QCoreApplication::exec() ()
   from /nix/store/g7d3s0avrfqm8k7y1drf918ggizx1y1c-qtbase-5.15.2/lib/libQt5Core.so.5
#22 0x000055555561073b in main ()
```
