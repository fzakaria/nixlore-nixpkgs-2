From: "tennox" <tennox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Wed, 19 Oct 2022 23:56:26 +0000
Message-ID: <145634.c1284715917@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-1284715917
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The override works for `pkgs.yarn` but not `pkgs.nodePackages.yarn`.

To resolve this (also useful for e.g. `nodePackages.pnpm`) it can be achieved by overlaying the default `nodejs` package:
```nix
overlays = [ (self: prevPkgs: {
    nodejs = prevPkgs.nodejs-16_x;
}) ]
```

which is then used to [build `nodePackages`](https://github.com/NixOS/nixpkgs/blob/5466ae6f3fed81b585d206419137ae955040b4f5/pkgs/development/node-packages/composition.nix#L5), so `nixpkgs.nodePackages.pnpm` will be using that version of nodejs:
```
$ pnpm node --version
v16.17.1
```
