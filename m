From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Lemmy Caddy config static path handling
Date: Sun, 20 Aug 2023 13:16:31 +0000
Message-ID: <249612.c1685283489@nixpkgs.nixlore.dev>
In-Reply-To: <249612@nixpkgs.nixlore.dev>
References: <249612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249612#issuecomment-1685283489
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current buildPhase of lemmy ui looks like
```
  buildPhase = ''
    # Yarn writes cache directories etc to $HOME.
    export HOME=$PWD/yarn_home

    ln -sf $PWD/node_modules $PWD/deps/lemmy-ui/
    echo 'export const VERSION = "${version}";' > $PWD/deps/lemmy-ui/src/shared/version.ts

    yarn --offline build:prod
  '';
```
how about you add something like
```
  buildPhase = ''
    # Yarn writes cache directories etc to $HOME.
    export HOME=$PWD/yarn_home
    export COMMIT_HASH=${src.rev}

    ln -sf $PWD/node_modules $PWD/deps/lemmy-ui/
    echo 'export const VERSION = "${version}";' > $PWD/deps/lemmy-ui/src/shared/version.ts

    yarn --offline build:prod
  '';
```

you just try to build that locally and try to run it with something like
`node ./result/dist/js/server.js`
then try to go to localhost.
The main request should fail, but the request for assets should show you some url and show you if the commit_hash trick worked.

you could make something better, but this is the simplest/worst thing that will test this.
