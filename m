From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Thu, 29 Dec 2022 14:41:39 +0000
Message-ID: <205954.c1367377400@nixpkgs.nixlore.dev>
In-Reply-To: <205954@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#issuecomment-1367377400
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still having trouble getting insync to start with this PR, both as-is and rebased onto nixpkgs master. Might I be missing something?
> 
> ```
> $ nix-build -A insync-v3
> ... 15 minutes of building pyside2 later ...
> $ result/bin/insync start --no-daemon
> Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
> /nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481/lib/insync/insync: symbol lookup error: /nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481/lib/insync/PySide2/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so: undefined symbol: _ZdlPvm, version Qt_5
> ```

Actually I got that during exiting of the insync instead:

```
$ ./result/bin/insync start --no-daemon
QXcbIntegration: Cannot create platform OpenGL context, neither GLX nor EGL are enabled
QSystemTrayIcon::setVisible: No Icon set
INFO     2022-12-29 16:40:36,692 [mainlogs:_log_run:138] Core(app_version=3.8.4.50481, platform=Linux-x86_64-nixos/22.11) initialized
INFO     2022-12-29 16:40:36,739 [mainsettings:_load_settings:236] Loaded settings, machine fingerprint = b29xkLEt4XijophExAsrl-hTWys=
INFO     2022-12-29 16:40:36,839 [inotify_manager:__init__:132] INotifyManager FS_ENCODING: utf-8
INFO     2022-12-29 16:40:36,840 [fswatcher:_start:57] LinuxFSWatcher._start
INFO     2022-12-29 16:40:36,840 [inotify_manager:_pull_loop:315] Inotify loop enter
INFO     2022-12-29 16:40:37,032 [fswatcher:watch:77] watch origin: /home/hellwolf/Documents/Personal/Google
INFO     2022-12-29 16:40:37,035 [app:start_core:65] core started
INFO     2022-12-29 16:40:37,035 [unix_socket_server:start:106] unix socket server thread start
js: Access to XMLHttpRequest at 'https://app.posthog.com/decide/?v=2&ip=1&_=1672324837152&ver=1.26.0' from origin 'file://' has been blocked by CORS policy: Cross origin requests are only supported for protocol schemes: http, data, chrome, chrome-extension, chrome-untrusted, https.
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Access to XMLHttpRequest at 'https://app.posthog.com/e/?ip=1&_=1672324837336&ver=1.26.0' from origin 'file://' has been blocked by CORS policy: Cross origin requests are only supported for protocol schemes: http, data, chrome, chrome-extension, chrome-untrusted, https.
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Access to XMLHttpRequest at 'https://app.posthog.com/decide/?v=2&ip=1&_=1672324838052&ver=1.26.0' from origin 'file://' has been blocked by CORS policy: Cross origin requests are only supported for protocol schemes: http, data, chrome, chrome-extension, chrome-untrusted, https.
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
js: Access to XMLHttpRequest at 'https://app.posthog.com/e/?ip=1&_=1672324841053&ver=1.26.0' from origin 'file://' has been blocked by CORS policy: Cross origin requests are only supported for protocol schemes: http, data, chrome, chrome-extension, chrome-untrusted, https.
js: Bad HTTP status: 0 
js: Enqueued failed request for retry in 6000
INFO     2022-12-29 16:40:44,629 [app:quit:80] quitting
INFO     2022-12-29 16:40:44,630 [unix_socket_server:stop:126] unix socket server thread stop
INFO     2022-12-29 16:40:44,636 [fswatcher:_stop:70] LinuxFSWatcher._stop
INFO     2022-12-29 16:40:44,659 [app:stop:75] core stopped
INFO     2022-12-29 16:40:44,660 [app:stop:77] clean exit
/nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481/lib/insync/insync: symbol lookup error: /nix/store/xch0pgrcpmzs4pvx2iabd603hg8xmpp8-insync-3.8.4.50481/lib/insync/PySide2/plugins/platforminputcontexts/libibusplatforminputcontextplugin.so: undefined symbol: _ZdlPvm, version Qt_5
```
