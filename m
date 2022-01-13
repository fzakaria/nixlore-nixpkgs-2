From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: 5.27.1 -> 5.29.1
Date: Thu, 13 Jan 2022 20:26:29 +0000
Message-ID: <154003.c1012489811@nixpkgs.nixlore.dev>
In-Reply-To: <154003@nixpkgs.nixlore.dev>
References: <154003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154003#issuecomment-1012489811
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.28.0 now consistently segfaults on my Wayland setup... Can anyone reproduce this and does it affect X11 as well?

```
Set Windows Application User Model ID (AUMID) { appUserModelId: 'org.whispersystems.signal-desktop' }
NODE_ENV production
NODE_CONFIG_DIR /nix/store/ril5ylx82kpbd67d2l6cycsz8lzmra1l-signal-desktop-5.28.0/lib/Signal/resources/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME undefined
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/michael/.config/Signal
config/get: Successfully read user config file
config/get: Successfully read ephemeral config file
making app single instance
{"level":30,"time":"2022-01-13T20:11:31.269Z","pid":3743869,"hostname":"jarvis","msg":"MainSQL: updateSchema:\n  Current user_version: 48;\n  Most recent db schema: 50;\n  SQLite version: 3.36.0;\n  SQLCipher version: 4.5.0 community;\n  (deprecated) schema_version: 251;\n"}
{"level":30,"time":"2022-01-13T20:11:31.286Z","pid":3743869,"hostname":"jarvis","msg":"app ready"}
{"level":30,"time":"2022-01-13T20:11:31.287Z","pid":3743869,"hostname":"jarvis","msg":"starting version 5.28.0"}
{"level":30,"time":"2022-01-13T20:11:31.287Z","pid":3743869,"hostname":"jarvis","msg":"media access status [object Undefined] [object Undefined]"}
{"level":30,"time":"2022-01-13T20:11:31.299Z","pid":3743869,"hostname":"jarvis","msg":"got fast spellcheck setting true"}
{"level":30,"time":"2022-01-13T20:11:31.304Z","pid":3743869,"hostname":"jarvis","msg":"getSystemTraySetting had no flags and did no DB lookups. Returning DoNotUseSystemTray"}
{"level":30,"time":"2022-01-13T20:11:31.305Z","pid":3743869,"hostname":"jarvis","msg":"Initializing BrowserWindow config: {\"show\":false,\"width\":1916,\"height\":1039,\"minWidth\":712,\"minHeight\":550,\"autoHideMenuBar\":false,\"titleBarStyle\":\"default\",\"backgroundColor\":\"#3a76f0\",\"webPreferences\":{\"devTools\":false,\"nodeIntegration\":false,\"nodeIntegrationInWorker\":false,\"contextIsolation\":false,\"preload\":\"[REDACTED]/preload.bundle.js\",\"nativeWindowOpen\":true,\"spellcheck\":true,\"backgroundThrottling\":false,\"enablePreferredSizeMode\":true},\"icon\":\"[REDACTED]/images/signal-logo-desktop-linux.png\",\"x\":0,\"y\":0}"}
[3743869:0113/211131.307469:ERROR:cursor_loader.cc(114)] Failed to load a platform cursor of type kNull
[3743937:0100/000000.354382:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
/run/current-system/sw/bin/signal-desktop: line 1: 3743869 Segmentation fault      (core dumped) /nix/store/ril5ylx82kpbd67d2l6cycsz8lzmra1l-signal-desktop-5.28.0/bin/signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland --disable-gpu
```

With `--disable-gpu` I get:
```
[13606039.685620] traps: signal-desktop[3743322] general protection fault ip:56210f9ef392 sp:7ffce197a180 error:0 in signal-desktop[56210ed56000+6a11000]
```

And without it I get:
```
[13606840.516143] signal-desktop[3751099]: segfault at 18 ip 00007f563a95e8b4 sp 00007ffff9915a40 error 4 in libGLESv2.so[7f563a8e3000+499000]
```
