From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: init at 3.71.16
Date: Mon, 10 Jul 2023 22:22:51 +0000
Message-ID: <241992.c1629811314@nixpkgs.nixlore.dev>
In-Reply-To: <241992@nixpkgs.nixlore.dev>
References: <241992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241992#issuecomment-1629811314
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

App does seem to crash occasionally without much error in the busy log stream. Something to keep an eye on.

EDIT:
Adding libsecret -
```bash
nixos/nixpkgs git:(jc/beeper*)./result/bin/beeper --help
Initializing todesktop runtime
16:43:06.693 › @todesktop/runtime: AutoUpdater: Setting up UpdaterAgent
Keytar unexpected error: Error: libsecret-1.so.0: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (node:electron/js2c/asar_bundle:2:1822)
    at Module._extensions..node (node:internal/modules/cjs/loader:1326:18)
    at Object.func [as .node] (node:electron/js2c/asar_bundle:2:2049)
    at Module.load (node:internal/modules/cjs/loader:1096:32)
    at Module._load (node:internal/modules/cjs/loader:937:12)
    at f._load (node:electron/js2c/asar_bundle:2:13330)
    at Module.require (node:internal/modules/cjs/loader:1120:19)
    at require (node:internal/modules/cjs/helpers:103:18)
    at Object.<anonymous> (/nix/store/aaq0m6k6pa5q3rawkp572i6jsihihxp6-beeper-extracted/resources/app.asar/.hak/hakModules/keytar/lib/keytar.js:1:14)
    at Module._compile (node:internal/modules/cjs/loader:1241:14) {
  code: 'ERR_DLOPEN_FAILED'
}
Options:
  --profile-dir {path}: Path to where to store the profile.
  --profile {name}:     Name of alternate profile to use, allows for running multiple accounts.
  --devtools:           Install and use react-devtools and react-perf.
  --no-update:          Disable automatic updating.
  --default-frame:      Use OS-default window decorations.
  --hidden:             Start the application hidden in the system tray.
  --help:               Displays this help message.
And more such as --proxy, see:https://electronjs.org/docs/api/command-line-switches
```
