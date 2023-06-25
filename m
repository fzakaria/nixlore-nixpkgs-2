From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lemmy: 0.17.4 -> 0.18.0
Date: Sun, 25 Jun 2023 06:57:50 +0000
Message-ID: <239690.c1605901661@nixpkgs.nixlore.dev>
In-Reply-To: <239690@nixpkgs.nixlore.dev>
References: <239690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239690#issuecomment-1605901661
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `lemmy-ui` fails to start:
```
Jun 25 05:28:06 nixos systemd[1]: Started Lemmy ui.
Jun 25 05:28:07 nixos node[3301544]: Inferno is in development mode.
Jun 25 05:28:07 nixos node[3301544]: /nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/node_modules/sharp/lib/sharp.js:37
Jun 25 05:28:07 nixos node[3301544]:   throw new Error(help.join('\n'));
Jun 25 05:28:07 nixos node[3301544]:   ^
Jun 25 05:28:07 nixos node[3301544]: Error:
Jun 25 05:28:07 nixos node[3301544]: Something went wrong installing the "sharp" module
Jun 25 05:28:07 nixos node[3301544]: Cannot find module '../build/Release/sharp-linux-x64.node'
Jun 25 05:28:07 nixos node[3301544]: Require stack:
Jun 25 05:28:07 nixos node[3301544]: - /nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/node_modules/sharp/lib/sharp.js
Jun 25 05:28:07 nixos node[3301544]: - /nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/node_modules/sharp/lib/constructor.js
Jun 25 05:28:07 nixos node[3301544]: - /nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/node_modules/sharp/lib/index.js
Jun 25 05:28:07 nixos node[3301544]: - /nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/dist/js/server.js
Jun 25 05:28:07 nixos node[3301544]: Possible solutions:
Jun 25 05:28:07 nixos node[3301544]: - Install with verbose logging and look for errors: "npm install --ignore-scripts=false --foreground-scripts --verbose sharp"
Jun 25 05:28:07 nixos node[3301544]: - Install for the current linux-x64 runtime: "npm install --platform=linux --arch=x64 sharp"
Jun 25 05:28:07 nixos node[3301544]: - Consult the installation documentation: https://sharp.pixelplumbing.com/install
Jun 25 05:28:07 nixos node[3301544]:     at Object.<anonymous> (/nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/node_modules/sharp/lib/sharp.js:37:9)
Jun 25 05:28:07 nixos node[3301544]:     at Module._compile (node:internal/modules/cjs/loader:1256:14)
Jun 25 05:28:07 nixos node[3301544]:     at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
Jun 25 05:28:07 nixos node[3301544]:     at Module.load (node:internal/modules/cjs/loader:1119:32)
Jun 25 05:28:07 nixos node[3301544]:     at Module._load (node:internal/modules/cjs/loader:960:12)
Jun 25 05:28:07 nixos node[3301544]:     at Module.require (node:internal/modules/cjs/loader:1143:19)
Jun 25 05:28:07 nixos node[3301544]:     at require (node:internal/modules/cjs/helpers:110:18)
Jun 25 05:28:07 nixos node[3301544]:     at Object.<anonymous> (/nix/store/p4rqch5s35nmmv023fwfd3nyjipm6db5-lemmy-ui/node_modules/sharp/lib/constructor.js:11:1)
Jun 25 05:28:07 nixos node[3301544]:     at Module._compile (node:internal/modules/cjs/loader:1256:14)
Jun 25 05:28:07 nixos node[3301544]:     at Module._extensions..js (node:internal/modules/cjs/loader:1310:10)
Jun 25 05:28:07 nixos node[3301544]: Node.js v18.16.1
```
