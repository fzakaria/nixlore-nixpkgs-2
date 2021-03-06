From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] @electron-forge/cli: init at 6.0.0-beta.54
Date: Sat, 06 Mar 2021 07:36:24 +0000
Message-ID: <115230.c791889974@nixpkgs.nixlore.dev>
In-Reply-To: <115230@nixpkgs.nixlore.dev>
References: <115230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115230#issuecomment-791889974
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange problem but the nixpkgs packaged ones seems to be creating files with read permission only. This is different from the npm installed one:

```
> nix-env -f ./default.nix -iA 'nodePackages.@electron-forge/cli'
> mkdir test/a
> cd test/a
> electron-forge init --template=typescript-webpack
✔ Checking your system
✔ Initializing Project Directory
✔ Initializing Git Repository
✔ Locating custom template: "typescript-webpack"
✔ Copying Starter Files
✔ Initializing NPM Module
✔ Setting up Forge configuration
✖ Setting up TypeScript configuration

An unhandled error has occurred inside Forge:
EACCES: permission denied, open '/test/a/src/index.html'
Error: EACCES: permission denied, open '/test/a/src/index.html'
```

The reason is that the files here are generated with only the read permission:

```
> ls -l /test/a/src
total 14K
-r--r--r-- 1 cmcdragonkai operators  162 Mar  6 18:30 index.css
-r--r--r-- 1 cmcdragonkai operators  253 Mar  6 18:30 index.html
-r--r--r-- 1 cmcdragonkai operators 1.5K Mar  6 18:30 index.js
```

When using the `electron-forge` from NPM, this doesn't occur.
