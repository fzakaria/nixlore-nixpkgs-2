From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Electrum context menus do not work under Gnome Wayland
Date: Sat, 23 Sep 2023 10:44:29 +0000
Message-ID: <256870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256870
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Context menus don't reliably show up when right clicking on a coin or transaction in Electrum.

Upstream issue is here: https://github.com/spesmilo/electrum/issues/8572

However, the workaround, which is to enable Wayland, also doesn't work for me. When I run, `QT_QPA_PLATFORM=wayland electrum -v` I get errors seen below.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run gnome wayland DE
2. Launch electrum
3. Notice context menus don't work
4. `QT_QPA_PLATFORM=wayland electrum -v`  also fails with errors to try wayland workaround for https://github.com/spesmilo/electrum/issues/8572

### Expected behavior
Context menus in Electrum should work in Gnome Wayland DE.

### Additional context
```
$ QT_QPA_PLATFORM=wayland electrum -v
  0.14 | I | i18n | gettext setting initial language to None
  0.25 | I | simple_config.SimpleConfig | electrum directory /home/xxx/.electrum
  0.26 | I | __main__ | get_default_language: detected default as lang='en_UK'
  0.26 | I | i18n | setting language to 'en_UK'
  0.26 | I | logging | Electrum version: 4.4.6 - https://electrum.org - https://github.com/spesmilo/electrum
  0.26 | I | logging | Python version: 3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0]. On platform: Linux-6.1.53-x86_64-with-glibc2.37
  0.26 | I | logging | Logging to file: None
  0.26 | I | logging | Log filters: verbosity '*', verbosity_shortcuts ''
  0.26 | I | daemon | failed to connect to JSON-RPC server Cannot connect to unix socket /home/xxx/.electrum/daemon_rpc_socket ssl:default [Connection refused]
  0.26 | I | p/plugin.Plugins | registering hardware bitbox02: ('hardware', 'bitbox02', 'BitBox02')
  0.26 | I | p/plugin.Plugins | registering hardware coldcard: ('hardware', 'coldcard', 'Coldcard Wallet')
  0.26 | I | p/plugin.Plugins | registering hardware digitalbitbox: ('hardware', 'digitalbitbox', 'Digital Bitbox wallet')
  0.27 | I | p/plugin.Plugins | registering hardware jade: ('hardware', 'jade', 'Jade wallet')
  0.27 | I | p/plugin.Plugins | registering hardware keepkey: ('hardware', 'keepkey', 'KeepKey wallet')
  0.30 | I | p/plugin.Plugins | loaded labels
  0.30 | I | p/plugin.Plugins | registering hardware ledger: ('hardware', 'ledger', 'Ledger wallet')
  0.30 | I | p/plugin.Plugins | registering hardware safe_t: ('hardware', 'safe_t', 'Safe-T mini wallet')
  0.30 | I | p/plugin.Plugins | registering hardware trezor: ('hardware', 'trezor', 'Trezor wallet')
  0.30 | I | p/plugin.Plugins | registering wallet type ('2fa', 'trustedcoin')
  0.30 | D | util.profiler | Plugins.__init__ 0.0407 sec
  0.30 | I | n/network | blockchains [0]
  0.30 | I | n/network | setting proxy {'mode': 'socks5', 'host': '127.0.0.1', 'port': '9050', 'user': '', 'password': ''}
  0.30 | I | n/network | Proxy is TOR
  0.30 | I | exchange_rate.FxThread | using exchange CoinGecko
  0.31 | D | util.profiler | Daemon.__init__ 0.0051 sec
  0.31 | I | daemon.Daemon | starting taskgroup.
  0.31 | I | daemon.Daemon | launching GUI: qt
  0.31 | I | gui.qt.ElectrumGui | Qt GUI starting up... Qt=5.15.10, PyQt=5.15.9
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
  0.31 | I | daemon.CommandsServer | now running and listening. socktype=unix, addr=/home/xxx/.electrum/daemon_rpc_socket
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

Aborted (core dumped)

```
### Notify maintainers

@joachifm @np @prusnak

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.53, NixOS, 23.05 (Stoat), 23.05.20230917.5d017a8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(xxx): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/i350z31lm6vgzmmy18bkfwcwwqag5hyw-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256870
