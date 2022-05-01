From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Sun, 01 May 2022 19:53:57 +0000
Message-ID: <170953.r958624013@nixpkgs.nixlore.dev>
In-Reply-To: <170953@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#pullrequestreview-958624013
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we put `libtensorflow`, `backend`, and `frontend` in separate files?

Also, did you consider using `nodePackages`? That's what I did for `deltachat-desktop` and it works the following way:
* `package.json` is downloaded and added to Nixpkgs
* that file is referenced in `pkgs/development/node-packages/node-packages.json`
* whenever `pkgs/development/node-packages/generate.sh` is run the dependencies for PhotoPrism are included in `pkgs/development/node-packages/node-packages.nix`
* in `pkgs/development/node-packages/default.nix` you have
```
photoprism = super."photoprism-../../servers/photoprism".override {
  meta.broken = true; # use the top-level package instead
};
```
* in `pkgs/servers/photoprism/frontend.nix` you use
```
nodejs-12_x.pkgs.photoprism.override {
  ...
}
```

The advantage is that it doesn't add as many lines of code to Nixpkgs, the disadvantage is that it doesn't respect `package-lock.json`.
