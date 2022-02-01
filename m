From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Tue, 01 Feb 2022 20:51:35 +0000
Message-ID: <157251.c1027275030@nixpkgs.nixlore.dev>
In-Reply-To: <157251@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#issuecomment-1027275030
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems not. I am not sure how you can download a flatpak file, but Github does not offer it on the nightly assets, neither Flathub, so the only option would be building it from source.

I have built this app from source and although the error message has disappeared, I get the following error when playing something:
```
·> ./result/bin/nuclear
      main › (node:2) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `nuclear --trace-deprecation ...` to show where the warning was created)
  renderer › Cannot read property 'sourceName' of undefined
### ERRORS WHEN PLAYING START HERE
      main › (node:2) UnhandledPromiseRejectionWarning: TypeError: Cannot read property 'write' of null
    at e.exports.send (/nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/home/runner/work/nuclear/nuclear/node_modules/discord-rpc/src/transports/ipc.js:155:17)
    at /nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/home/runner/work/nuclear/nuclear/node_modules/discord-rpc/src/client.js:166:22
    at new Promise (<anonymous>)
    at e.exports.request (/nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/home/runner/work/nuclear/nuclear/node_modules/discord-rpc/src/client.js:164:12)
    at e.exports.clearActivity (/nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/home/runner/work/nuclear/nuclear/node_modules/discord-rpc/src/client.js:550:17)
    at hn.clear (/nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/src/services/discord/index.ts:97:16)
    at da.name [as onClearTrackList] (/nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/src/controllers/player.ts:63:18)
    at IpcMainImpl.<anonymous> (/nix/store/sdmfajqr1rg4r43l2k05bhbz2c7niw20-nuclear-nightly-extracted/resources/app.asar/dist/webpack:/src/utils/container.ts:54:39)
    at IpcMainImpl.emit (events.js:315:20)
    at Object.<anonymous> (electron/js2c/browser_init.js:161:9715)
    at Object.emit (events.js:315:20)
      main › (node:2) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
      main › (node:2) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
      main › error trying to set discord activity
```
Luckily, someone has also this issue (https://github.com/nukeop/nuclear/issues/1176)
