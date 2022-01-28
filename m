From: "wakira" <wakira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epgstation crashes on startup
Date: Fri, 28 Jan 2022 14:28:18 +0000
Message-ID: <157148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157148
X-GitHub-Login: wakira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
epgstation crashes on latest nixos-unstable
```
Jan 28 21:05:54 a64-desktop-nixos systemd[1]: Starting DTV Software in Japan....
Jan 28 21:05:54 a64-desktop-nixos systemd[1]: Started DTV Software in Japan..
Jan 28 21:05:55 a64-desktop-nixos epgstation[2805]: > EPGStation@1.7.5 start
Jan 28 21:05:55 a64-desktop-nixos epgstation[2805]: > node dist/server/index.js
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: node:internal/modules/cjs/loader:1183
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:   return process.dlopen(module, path.toNamespacedPath(filename));
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:                  ^
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: Error: The module '/nix/store/b3pzjjpk7f6kq6ib1c789yf2xmv64l9i-EPGStation-1.7.5/lib/node_modules/EPGStation/node_modules/diskusage/build/Release/diskusage.node'
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: was compiled against a different Node.js version using
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: NODE_MODULE_VERSION 83. This version of Node.js requires
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: NODE_MODULE_VERSION 93. Please try re-compiling or re-installing
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: the module (for instance, using `npm rebuild` or `npm install`).
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Object.Module._extensions..node (node:internal/modules/cjs/loader:1183:18)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Module.load (node:internal/modules/cjs/loader:981:32)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Function.Module._load (node:internal/modules/cjs/loader:822:12)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Module.require (node:internal/modules/cjs/loader:1005:19)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at require (node:internal/modules/cjs/helpers:102:18)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Object.<anonymous> (/nix/store/b3pzjjpk7f6kq6ib1c789yf2xmv64l9i-EPGStation-1.7.5/lib/node_modules/EPGStation/node_modules/diskusage/index.js:1:14)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Module._compile (node:internal/modules/cjs/loader:1101:14)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Object.Module._extensions..js (node:internal/modules/cjs/loader:1153:10)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Module.load (node:internal/modules/cjs/loader:981:32)
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:     at Function.Module._load (node:internal/modules/cjs/loader:822:12) {
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]:   code: 'ERR_DLOPEN_FAILED'
Jan 28 21:05:56 a64-desktop-nixos epgstation[3366]: }
Jan 28 21:05:56 a64-desktop-nixos systemd[1]: epgstation.service: Main process exited, code=exited, status=1/FAILURE
Jan 28 21:05:56 a64-desktop-nixos systemd[1]: epgstation.service: Failed with result 'exit-code'.

```
### Steps To Reproduce
enable epgstation service

### Expected behavior
epgstation service runs without crashing

### Notify maintainers

@midchildan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157148
