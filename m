From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Mon, 19 Apr 2021 10:13:33 +0000
Message-ID: <119319.c822352457@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-822352457
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I took a look and PeerTube seems to need two (or three) steps to be installed:
1. yarn install
2. (npm install)
3. npm run build

Step 1 creates the `node_modules` directories in the root directory and the client directory.

My strategy would be to keep a single `mkYarnPackage` with a `postInstall` for the extra steps:
```
  pkgConfig.peertube = {
    postInstall = ''
      patchShebangs --build ../..
      npm install
      npm run build
    '';
  };
```
It's possible to use the Nix code generated `node2nix` to generate Nix files allowing to run the `npm` commands in a sandboxed environment. (see https://github.com/svanderburg/node2nix#using-the-nodejs-environment-in-other-nix-derivations)
Indeed, some packages needs fixes (bcrypt) and I failed at this stage…

One thing is certain: you need to test this package with sandboxing enabled, or you won't catch 100% of errors related to Yarn/NPM doing (non fixed-output) network requests.
