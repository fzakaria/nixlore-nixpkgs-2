From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tabby
Date: Sun, 14 Jan 2024 18:29:27 +0000
Message-ID: <233509.c1891029160@nixpkgs.nixlore.dev>
In-Reply-To: <233509@nixpkgs.nixlore.dev>
References: <233509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233509#issuecomment-1891029160
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually attempted to build Tabby myself today — however, the package.json and yarn.lock seem to be mildly malformed: `yarn2nix` relies on `package.json` having a `name` field, for example, which Tabby's doesn't have; even after I manually patched in name information, building still results in an indecipherable error that reads like this:
```console
tabby-modules> Running phase: patchPhase
tabby-modules> Running phase: updateAutotoolsGnuConfigScriptsPhase
tabby-modules> Running phase: configurePhase
tabby-modules> Running phase: buildPhase
tabby-modules> yarn config v1.22.19
tabby-modules> success Set "yarn-offline-mirror" to "/nix/store/lcb2fn41id44a0qzsabznhjhw7ikdmnb-offline".
tabby-modules> Done in 0.02s.
tabby-modules> yarn install v1.22.19
tabby-modules> [1/4] Resolving packages...
tabby-modules> warning Lockfile has incorrect entry for "pug@^2.0.0-alpha7". Ignoring it.
tabby-modules> warning Lockfile has incorrect entry for "pug@^2.0.0-rc.2". Ignoring it.
tabby-modules> error Couldn't find any versions for "pug" that matches "^2.0.0-alpha7" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
tabby-modules> info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
tabby-modules> Error: Couldn't find any versions for "pug" that matches "^2.0.0-rc.2" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
tabby-modules>     at MessageError.ExtendableBuiltin (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
tabby-modules>     at new MessageError (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
tabby-modules>     at NpmResolver.<anonymous> (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
tabby-modules>     at Generator.next (<anonymous>)
tabby-modules>     at step (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
tabby-modules>     at /nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
tabby-modules> Error: Couldn't find any versions for "pug" that matches "^2.0.0-rc.2" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
tabby-modules>     at MessageError.ExtendableBuiltin (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
tabby-modules>     at new MessageError (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
tabby-modules>     at NpmResolver.<anonymous> (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
tabby-modules>     at Generator.next (<anonymous>)
tabby-modules>     at step (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
tabby-modules>     at /nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
error: builder for '/nix/store/7sq20dmx8ha9k9phww3q60v0i9fg0ys8-tabby-modules-1.0.205.drv' failed with exit code 1;
       last 10 log lines:
       >     at Generator.next (<anonymous>)
       >     at step (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
       >     at /nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
       > Error: Couldn't find any versions for "pug" that matches "^2.0.0-rc.2" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
       >     at MessageError.ExtendableBuiltin (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:721:66)
       >     at new MessageError (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:750:123)
       >     at NpmResolver.<anonymous> (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:50438:15)
       >     at Generator.next (<anonymous>)
       >     at step (/nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:310:30)
       >     at /nix/store/fpi2d88hrwazxm7ign8ivapcnwfzaj1g-yarn-1.22.19/libexec/yarn/lib/cli.js:321:13
       For full logs, run 'nix log /nix/store/7sq20dmx8ha9k9phww3q60v0i9fg0ys8-tabby-modules-1.0.205.drv'.
error: 1 dependencies of derivation '/nix/store/k0a1vn4hy2706plbs1fryxwa0v08danm-tabby-1.0.205.drv' failed to build
```
I don't use Yarn myself so I really have no idea what's going on. I inspected the lockfile myself and nothing appears to be missing, and I don't know if there's a way to see what exactly went wrong in Yarn's end. But honestly, it's this kind of difficulty that really dissuades Nixpkgs maintainers from packaging Tabby correctly — we're definitely in help wanted territory, I suspect
