From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: signal-desktop crashes when using command-line switches to enable wayland
Date: Fri, 14 Jan 2022 22:45:41 +0000
Message-ID: <155050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155050
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Signal-desktop crashes when I try to get it to use wayland.
(It runs fine using Xwayland)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Signal under Nix(OS)
2. Start wayland compositor (e.g. sway).
3. Run signal with wayland support enabled: `signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland`
I get the following messages:

```
$ signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland
Set Windows Application User Model ID (AUMID) { appUserModelId: 'org.whispersystems.signal-desktop' }
NODE_ENV production
NODE_CONFIG_DIR /nix/store/847ppywmyrxifylb0v1maqr3rp6ghwa5-signal-desktop-5.27.0/lib/Signal/resources/app.asar/config
NODE_CONFIG {}
ALLOW_CONFIG_MUTATIONS undefined
HOSTNAME undefined
NODE_APP_INSTANCE undefined
SUPPRESS_NO_CONFIG_WARNING undefined
SIGNAL_ENABLE_HTTP undefined
userData: /home/amy/.config/Signal
config/get: Successfully read user config file
config/get: Successfully read ephemeral config file
making app single instance
[2679056:0114/222114.754649:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
[2679056:0114/222114.755777:ERROR:viz_main_impl.cc(161)] Exiting GPU process due to errors during initialization
{"level":30,"time":"2022-01-14T22:21:14.778Z","pid":2678988,"hostname":"wombat11k","msg":"MainSQL: updateSchema:\n  Current user_version: 46;\n  Most recent db schema: 46;\n  SQLite version: 3.36.0;\n  SQLCipher version: 4.5.0 community;\n  (deprecated) schema_version: 234;\n"}
{"level":30,"time":"2022-01-14T22:21:14.780Z","pid":2678988,"hostname":"wombat11k","msg":"app ready"}
{"level":30,"time":"2022-01-14T22:21:14.780Z","pid":2678988,"hostname":"wombat11k","msg":"starting version 5.27.0"}
{"level":30,"time":"2022-01-14T22:21:14.781Z","pid":2678988,"hostname":"wombat11k","msg":"media access status [object Undefined] [object Undefined]"}
{"level":30,"time":"2022-01-14T22:21:14.782Z","pid":2678988,"hostname":"wombat11k","msg":"got fast spellcheck setting true"}
{"level":30,"time":"2022-01-14T22:21:14.782Z","pid":2678988,"hostname":"wombat11k","msg":"getSystemTraySetting had no flags and did no DB lookups. Returning DoNotUseSystemTray"}
{"level":30,"time":"2022-01-14T22:21:14.782Z","pid":2678988,"hostname":"wombat11k","msg":"Location reset needed"}
{"level":30,"time":"2022-01-14T22:21:14.782Z","pid":2678988,"hostname":"wombat11k","msg":"Initializing BrowserWindow config: {\"show\":false,\"width\":1276,\"height\":1383,\"minWidth\":712,\"minHeight\":550,\"autoHideMenuBar\":false,\"titleBarStyle\":\"default\",\"backgroundColor\":\"#3a76f0\",\"webPreferences\":{\"devTools\":false,\"nodeIntegration\":false,\"nodeIntegrationInWorker\":false,\"contextIsolation\":false,\"preload\":\"[REDACTED]/preload.bundle.js\",\"nativeWindowOpen\":true,\"spellcheck\":true,\"backgroundThrottling\":false,\"enablePreferredSizeMode\":true},\"icon\":\"[REDACTED]/images/signal-logo-desktop-linux.png\"}"}
[2679104:0100/000000.817733:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
zsh: trace trap (core dumped)  signal-desktop --enable-features=UseOzonePlatform --ozone-platform=wayland
```
### Expected behavior
I expect signal-desktop to launch.

### Screenshots
Not applicable.

### Additional context
Possibly related: https://github.com/signalapp/Signal-Desktop/issues/5719

I examined [signal-desktop/default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix#L137) to see if there were relevant build parameters that I could modify, but I didn't see any.

### Notify maintainers

@primeos 

### Metadata

```console
 nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - channels(amy): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155050
