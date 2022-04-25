From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages from `nodePackages_latest` don't result in executables in $PATH.
Date: Mon, 25 Apr 2022 19:20:57 +0000
Message-ID: <145432.c1108948247@nixpkgs.nixlore.dev>
In-Reply-To: <145432@nixpkgs.nixlore.dev>
References: <145432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145432#issuecomment-1108948247
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CMCDragonkai I’m sure. `master` has 1.9.0 with some patches, see this override:

https://github.com/NixOS/nixpkgs/blob/87d34a6b8982e901b8e50096b8e79ebc0e66cda0/pkgs/development/node-packages/default.nix#L251-L294

It is easy to verify that 1.9.0 is equally affected without relying on nixpkgs:

```console
$ echo `["yarn"]` > node-packages.json

$ npx node2nix@1.9.0 --version
Need to install the following packages:
  node2nix@1.9.0
Ok to proceed? (y) y
node2nix 1.9.0

$ npx node2nix@1.9.0 --pkg-name nodejs-16_x --input node-packages.json 
info attempt registry request try #1 at 12:10:57 PM
http request GET https://registry.npmjs.org/yarn
http 200 https://registry.npmjs.org/yarn

$ nix-build -A yarn
…

$ ls result/
lib

$ npx node2nix@1.9.0 --pkg-name nodejs-14_x --input node-packages.json 
info attempt registry request try #1 at 12:14:27 PM
http request GET https://registry.npmjs.org/yarn
http 200 https://registry.npmjs.org/yarn

$ nix-build -A yarn
…

$ ls result/
bin  lib

```

Same results with 1.9.0, 1.10.0, and 1.11.0. It really is a difference between `--pkg-name nodejs-14_x` and `--pkg-name nodejs-16_x`, not a difference between node2nix versions.

In nixpkgs, it’s the difference between `nodePackages` and `nodePackages_latest` for the same reason, because `nodePackages` is defined with `.override { nodejs = nodejs-14_x; }`, while `nodePackages_latest` gets `nodejs_latest` which is `nodejs-16_x`.
