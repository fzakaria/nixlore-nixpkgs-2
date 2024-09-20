From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Fri, 20 Sep 2024 15:59:53 +0000
Message-ID: <195231.c2364049999@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-2364049999
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated. The package compiles and starts successfully, but then fails with this error when running it:
```
App threw an error during load
Error: Cannot find module 'body-parser'
Require stack:
- /nix/store/y18anvcdqk1qk406v0m93i74gpva6f1l-vikunja-desktop-0.24.3/share/lib/vikunja-desktop/resources/app.asar/node_modules/express/lib/express.js
- /nix/store/y18anvcdqk1qk406v0m93i74gpva6f1l-vikunja-desktop-0.24.3/share/lib/vikunja-desktop/resources/app.asar/node_modules/express/index.js
- /nix/store/y18anvcdqk1qk406v0m93i74gpva6f1l-vikunja-desktop-0.24.3/share/lib/vikunja-desktop/resources/app.asar/main.js
    at Module._resolveFilename (node:internal/modules/cjs/loader:1152:15)
    at s._resolveFilename (node:electron/js2c/browser_init:2:121381)
    at Module._load (node:internal/modules/cjs/loader:993:27)
    at c._load (node:electron/js2c/node_init:2:17025)
    at Module.require (node:internal/modules/cjs/loader:1240:19)
    at require (node:internal/modules/helpers:179:18)
    at Object.<anonymous> (/nix/store/y18anvcdqk1qk406v0m93i74gpva6f1l-vikunja-desktop-0.24.3/share/lib/vikunja-desktop/resources/app.asar/node_modules/express/lib/express.js:15:18)
    at Module._compile (node:internal/modules/cjs/loader:1373:14)
    at Module._extensions..js (node:internal/modules/cjs/loader:1432:10)
    at Module.load (node:internal/modules/cjs/loader:1215:32)
```
I have absolutely no idea why it does this. The packages compiled by upstream work fine, so this does not seem to be a problem of dependency declaration here.

After having spent a few hours on this without anything really to show for, I wonder if it would be easier to fetch the built package by upstream and patch it?
