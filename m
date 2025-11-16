From: "tobz619" <tobz619@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `deemix-gui`
Date: Sun, 16 Nov 2025 16:26:43 +0000
Message-ID: <171111.c3538921983@nixpkgs.nixlore.dev>
In-Reply-To: <171111@nixpkgs.nixlore.dev>
References: <171111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171111#issuecomment-3538921983
X-GitHub-Login: tobz619
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After two years, I think I finally have a working build to at least be able to start the server as a service from the source code on Gitlab.

UPDATE: I'm unable to build it in such a way where you can call `deemix-gui` and the UI opens up in a window. Currently, I get a problem where port `6595` is already in use, even though no other services are deployed on the port.

I will add it to nixpkgs next weekend when I have a better idea and more time from dayjob.

For those who want to get ahead:

The general strategy involves:
1) Pull the deemix-gui repository via git.
2) Use yarn to build the using `yarn install-all` while online: this will update package.json and yarn.lock for everything.
3) Copy the new yarn.locks to a local folder when you'll be building the package.
4) Use `mkDerivation` and `fetchYarnDeps` to pull the *local* newly discovered yarn.lock from the local area. *IMPORTANT*: The `hash`es you want are for the local .lock files, not the ones from Gitlab.
5) In the `patchPhase`, use `diff -u <old-yarn.lock> <new-yarn.lock> > <diff.patch>` followed by `patch <old-yarn.lock> <diff.patch>` to now update the yarn locks for each of the rootdir, `webui` and `server` yarn locks to patch the src yarn.locks to what they should be.
6) In the build phase, install all of them using `yarn config --offline set yarn-offline-mirror $[folder-offline-cache]` and `yarn install [--cwd [module]] --offline -- frozen-lockfile --ignore-platform --ignore-scripts --non-interactive`; then build `webui` and `server` using `yarn --cwd server build && yarn --cwd webui build`.

7) In the install phase, you'll be copying the built products to `$out/etc/deemix-gui` -- this is the end of building the package

8) Then finally, you'll make a service by using `pkgs.callPackage` on your build deemix package, you start script wiil cd into it's `etc` directory and use `${pkgs.yarn}/bin/yarn start-server`.

NB: you can use a substitute inplace to change the default listen address from `127.0.0.1` to `0.0.0.0`
