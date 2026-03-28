From: "theunpleasantowl" <theunpleasantowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cider: unable to start with --ozone-platform=wayland
Date: Sat, 28 Mar 2026 22:18:33 +0000
Message-ID: <204488.c4148916701@nixpkgs.nixlore.dev>
In-Reply-To: <204488@nixpkgs.nixlore.dev>
References: <204488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204488#issuecomment-4148916701
X-GitHub-Login: theunpleasantowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can’t get this application to work in any Nix environment, including X11.
Can someone confirm if this package is just broken?

stderr when running under wmaker (X11):
```
[18:15:07.284] [info]  remote broadcasted
This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). The promise rejected with the reason:
TypeError: Cannot read properties of undefined (reading '0')
    at Function.getLocale (file:///nix/store/nx0b1qrl3rzzv0qn21w04mnlsqf8hjvq-cider-1.6.3-extracted/resources/app.asar/src/main/base/utils.ts:122:29)
    at AppEvents.setTray (file:///nix/store/nx0b1qrl3rzzv0qn21w04mnlsqf8hjvq-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:326:23)
    at AppEvents.InitTray (file:///nix/store/nx0b1qrl3rzzv0qn21w04mnlsqf8hjvq-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:282:10)
    at AppEvents.bwCreated (file:///nix/store/nx0b1qrl3rzzv0qn21w04mnlsqf8hjvq-cider-1.6.3-extracted/resources/app.asar/src/main/base/app.ts:154:12)
    at file:///nix/store/nx0b1qrl3rzzv0qn21w04mnlsqf8hjvq-cider-1.6.3-extracted/resources/app.asar/src/main/index.ts:60:11
    at processTicksAndRejections (node:internal/process/task_queues:95:5)
```

```
➜ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`
```

If Cider is broken upstream and not fixable in nixpkgs, it should be removed from nixpkgs.
