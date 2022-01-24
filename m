From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Mon, 24 Jan 2022 22:47:33 +0000
Message-ID: <135841.c1020626828@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-1020626828
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasj19 Thanks for testing!

> There is a merge conflict 

I've rebased the PR, so this should be gone. If you actually want to use it while it's not merged, I would suggest you head over to [this repo](https://github.com/blitz/tuxedo-nixos/).

> and the following message `error: Package ‘electron-11.5.0’ in /home/daniel/workspace/projects/nixpkgs/pkgs/development/tools/electron/generic.nix:25 is marked as insecure, refusing to evaluate.`

Checkout [blitz/tuxedo-nixos#troubleshooting](https://github.com/blitz/tuxedo-nixos/#troubleshooting) and https://github.com/tuxedocomputers/tuxedo-control-center/issues/148. 

> 
> I added the electron package to the exceptions for now and started building.
> 
> Edit: build finished and got this result:
> 
> ```
> 
> /bin/sh: line 1: prime-select: command not found
> /bin/sh: line 1: prime-supported: command not found

This is harmless, unless you have a nVidia PRIME system. In this case, please say so. It would be interesting to see whether we get this to work.

> (node:74258) electron: The default of contextIsolation is deprecated and will be changing from false to true in a future release of Electron.  See https://github.com/electron/electron/issues/23506 for more information
> (node:74258) UnhandledPromiseRejectionWarning: TypeError: Cannot read property 'on' of undefined
>     at TccDBusController.onModeReapplyPendingChanged (/nix/store/nd10h9900zy5fvzgsc282n6c5hripn1b-tuxedo-control-center-1.1.2/e-app/common/classes/TccDBusController.js:206:24)
>     at /nix/store/nd10h9900zy5fvzgsc282n6c5hripn1b-tuxedo-control-center-1.1.2/e-app/e-app/main.js:150:17
>     at processTicksAndRejections (internal/process/task_queues.js:97:5)
> (node:74258) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1)
> (node:74258) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
> ```

These need to be reported upstream. If there is specific broken functionality, we can try to patch it. I would welcome help for this.
