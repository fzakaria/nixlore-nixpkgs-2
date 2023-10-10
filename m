From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: etherpad
Date: Tue, 10 Oct 2023 16:46:59 +0000
Message-ID: <117608.c1755840542@nixpkgs.nixlore.dev>
In-Reply-To: <117608@nixpkgs.nixlore.dev>
References: <117608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117608#issuecomment-1755840542
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a bit of a go today; ran into quite a lot of issues trying to package with `buildNPMModule`:
- etherpad is using the old npm lockfile version, I had to regenerate it with npm and add a patch, otherwise `fetch-npm-deps` complained about missing hashes
- etherpad's install script does some kind of funky symlinking of itself back into node_modules - without this trying to resolve dev deps fails (even if you set `npmInstallFlags = [ "--omit=dev" ]`) because `etherpad-cli-client` depends on `ep_etherpad-lite`. To fix this I patched to remove `etherpad-cli-client` from devdependencies
- There's no build step, so you need to set `dontNpmBuild = true;`
- It tries to find it's own base path and makes assumptions about what it looks like, so you have to patch `AbsolutePaths.js` to account for it
- Once you actually get it to run, it *shells out to npm to try to find installed plugins*, so you need to set makeWrapperArgs to include a path to npm.
- And even then, once you get it to run with a config file so it doesn't try to create a database file in the nix store, it will break due to trying to read files with hard-coded path prefixes.

At this point I decided that was enough computering for one day. Here's a gist with where I got to: https://gist.github.com/wlcx/b6cec22ddc9e6b1869bc9a30262ae08f
