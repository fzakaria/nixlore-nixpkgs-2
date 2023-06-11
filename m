From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.7.4 -> 5.0.7
Date: Sun, 11 Jun 2023 00:43:17 +0000
Message-ID: <237122.r1473527864@nixpkgs.nixlore.dev>
In-Reply-To: <237122@nixpkgs.nixlore.dev>
References: <237122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237122#pullrequestreview-1473527864
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

built and tested basic functionality on x86_64: looks good. trying to build it for aarch64 but it fails:
```console
$ NIXPKGS_ALLOW_INSECURE=1 nix build --impure '.#pkgsCross.aarch64-multiplatform.whalebird' --keep-failed
...
$ nix log /nix/store/3d6sd7yflvb7vpzddv6c8l2f94z5d776-whalebird-aarch64-unknown-linux-gnu-5.0.6.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/3d6sd7yflvb7vpzddv6c8l2f94z5d776-whalebird-aarch64-unknown-linux-gnu-5.0.6.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
node:internal/fs/utils:347
    throw err;
    ^

Error: ENOENT: no such file or directory, open '/build/opt/Whalebird/resources/app.asar.unpacked/node_modules/better-sqlite3/build/node_gyp_bins/python3'
    at Object.openSync (node:fs:601:3)
    at Object.readFileSync (node:fs:469:35)
    at module.exports.readFileSync (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/lib/disk.js:110:17)
    at module.exports.extractAll (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/lib/asar.js:204:28)
    at Command.<anonymous> (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/bin/asar.js:72:10)
    at Command.listener [as _actionHandler] (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/node_modules/commander/index.js:413:31)
    at Command._parseCommand (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/node_modules/commander/index.js:914:14)
    at Command._dispatchSubcommand (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/node_modules/commander/index.js:865:18)
    at Command._parseCommand (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/node_modules/commander/index.js:882:12)
    at Command.parse (/nix/store/3lzirw2j0brpr7j5r62n8vwjs4dn68ml-asar-3.2.0/lib/node_modules/asar/node_modules/commander/index.js:717:10) {
  errno: -2,
  syscall: 'open',
  code: 'ENOENT',
  path: '/build/opt/Whalebird/resources/app.asar.unpacked/node_modules/better-sqlite3/build/node_gyp_bins/python3'
}

Node.js v18.16.0
```
you think that's an issue on my machine due to the `--impure` flag (can't build it without that `NIXPKGS_ALLOW_INSECURE` flag since electron 21 is marked EOL), or does this break aarch64 for others too?
