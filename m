From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Fri, 27 Aug 2021 14:44:28 +0000
Message-ID: <130105.c907256147@nixpkgs.nixlore.dev>
In-Reply-To: <130105@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#issuecomment-907256147
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: forget what i said ...
currently on nixos, packaging node apps from source is too much of a pain in the ass

> Ideally if we build from source the bin variant can be removed.

so lets build from source in the first place ... the biggest problem:

~~aether is abandonware~~

### aether is old

probably the devs focus on [the web version](https://aether.app/)

the last serious [commit](https://github.com/aethereans/aether-app/commits/master) was two years ago (53b6c8b from 2019-09-20)

only 9 commits in the git repo
many go tests are failing (internal api has changed)
old node dependencies
old node code (commonjs, require)

... so this looks not like something "we" want in nixpkgs,
but rather in NUR, assuming we can fix the build

apart from that:
aether has 3 parts: backend, frontend, client

backend and frontend are go modules,
and [with some patching](https://github.com/milahu/aether-app/tree/fix-inconsistent-vendoring) these [can be built with buildGoModule](https://github.com/milahu/nur-packages/blob/master/pkgs/aether/default.nix)

### frontend

> rpc error: code = Unavailable desc = all SubConns are in TransientFailure, latest connection error: connection error: desc = "transport: Error while dialing dial tcp 127.0.0.1:47001: connect: connection refused"

but the frontend will store 700MB of something in `$HOME/.config/Air Labs/Aether/`

### client

electron shows an empty window
electron devtools are broken:

> (node:711053) electron: Failed to load URL: devtools://devtools/bundled/devtools_app.html?remoteBase=https://chrome-devtools-frontend.appspot.com/serve_file/@9fd6d71864d3fcf9182cd7caf00f7d46d4e8ebcb/&can_dock=true&toolbarColor=rgba(223,223,223,1)&textColor=rgba(0,0,0,1)&experiments=true with error: ERR_BLOCKED_BY_CLIENT

the client is a javascript/vue/electron app
which is a bit of a pain to package in nix ...

~~i can generate nix files with node2nix,
but something in the node2nix expression looks for `/package.json`
but that file is in `/aether-core/aether/client/package.json`~~
node2nix expects package.json in the same folder as node-env.nix etc
better tool is [npmlock2nix](https://github.com/tweag/npmlock2nix)

but its easy to build the client with npm:
```
git clone --depth 1 https://github.com/milahu/aether-app --branch fix-inconsistent-vendoring
cd aether-app/aether-core/aether/client/
npm install
npm run wpbuild # wp = webpack
nix-shell -p electron --run 'electron .'
```
we dont need the original bundling (compress with upx, create docker image)
