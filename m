From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] standardnotes: 3.3.3 -> 3.5.11
Date: Wed, 09 Dec 2020 03:20:05 +0000
Message-ID: <106392.c741500226@nixpkgs.nixlore.dev>
In-Reply-To: <106392@nixpkgs.nixlore.dev>
References: <106392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106392#issuecomment-741500226
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this update on nixos 20.09 and running standardnotes results in:

A JavaScript error occurred in the main process
Uncaught Exception:
Error: libsecret-1.so.0: cannot open shared object file: No such file or directory
    at process.func [as dlopen] (electron/js2c/asar.js:140:31)
    at Object.Module._extensions..node (internal/modules/cjs/loader.js:1034:18)
    at Object.func [as .node] (electron/js2c/asar.js:149:18)
    at Module.load (internal/modules/cjs/loader.js:815:32)
    at Module._load (internal/modules/cjs/loader.js:727:14)
    at Function.Module._load (electron/js2c/asar.js:769:28)
    at Module.require (internal/modules/cjs/loader.js:852:19)
    at require (internal/modules/cjs/helpers.js:74:18)
    at Object.<anonymous> (/nix/store/6vfxldyk57frisblyqs3mba8w8v5qcda-standardnotes-3.5.11-extracted/resources/app.asar/node_modules/keytar/lib/keytar.js:1:14)
    at Module._compile (internal/modules/cjs/loader.js:967:30)

I expected to find libsecret added to the libraries 'expected in an appimage install' in master (i.e., pkgs/build-support/appimage/default.nix) that I'm missing in 20.09, but don't see any changes there. I'll keep poking around, but love to get this working on 20.09.
