From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc does not build on master
Date: Mon, 06 Jun 2022 21:48:19 +0000
Message-ID: <176127.c1147966124@nixpkgs.nixlore.dev>
In-Reply-To: <176127@nixpkgs.nixlore.dev>
References: <176127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176127#issuecomment-1147966124
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me as a temporary fix:
```
  nixpkgs.overlays = [
    (self: super: {
       hedgedoc = super.hedgedoc.overrideAttrs (old: {
         # see https://github.com/NixOS/nixpkgs/issues/176127#issuecomment-1146782555
         preBuild = ''
           export HOME=$TMPDIR
         '';
       });
    })
  ];
```
Should we commit a fix for hedgedoc while we are thinking about more general solutions?

The responsible commit is a patch update of nodejs but this seems to do six minor updates for npm (see [this](https://github.com/nodejs/node/releases/tag/v16.15.1) and [this](https://github.com/nodejs/node/compare/v16.15.0...v16.15.1#diff-5b76e1f97a05c3c800f1afbbdfc11f5641ae44bace163738a13f91238cd674b1)).

I think it might be interesting to know why the newer npm insist on having a home. strace shows several `statx` and one `openat` on paths in $HOME but none of this is fatal. Then, it tries `mkdir` and bails out. The stacktrace has libuv and libc so I assume that the call is from Javascript and I don't know an easy way to find out more from the strace.

If it can access its home, it will create a `.npm` directory with `_update-notifier-last-checked`, [`_cacache`](https://github.com/nodejs/node/blob/1b8300b238923822ea0934b196e3a9e97e0a0893/deps/npm/docs/content/commands/npm-cache.md) and `_logs`. This first one [should be fine](https://github.com/nodejs/node/blob/v16.15.1/deps/npm/lib/utils/update-notifier.js#L129). The location of the others can be configured by [cache](https://github.com/nodejs/node/blob/1b8300b238923822ea0934b196e3a9e97e0a0893/deps/npm/docs/content/commands/npm-cache.md#cache) and [logs-dir](https://github.com/nodejs/node/blob/2d84620f867cfc18be1a50f4e5f076dd79ba22e4/deps/npm/docs/content/using-npm/logging.md#setting-log-file-location). The important one seems to be `cache` (the error code is not 243 but I think this is because the mkdir will see EROFS rather than ENOENT here):
```
$ export HOME=/nix/store/homeless
$ npm help ; echo $?
254
$ npm help --logs-dir=y ; echo $?
254
$ npm help --cache=x ; echo $?
npm <command>
...
$ find x
x
x/_logs
x/_logs/2022-06-06T21_08_26_555Z-debug-0.log
$ npm --cache=x2 run install --build-from-source --nodedir=/nix/store/nbayk94b9w60mgdq9640241jr24hrdw4-nodejs-16.15.1/include/node
... (lots of output, does not abort immediately)
```
As this also breaks the `npm help` command, we should maybe report this upstream rather than work around it? I think this might be [on purpose](https://github.com/nodejs/node/blob/6375b13de86d0e993e0e2798ce77c5812598b953/deps/npm/lib/npm.js#L243) but I would expect a useful error message in that case. What do you think?

Regarding a fix in nixpkgs: We can set `$npm_config_cache` instead of `$HOME` (e.g. `export npm_config_cache=$TMPDIR/.npm`). This should do the same thing as passing `--cache` but we can apply it in a hook script. As this should only be used by npm (in contrast to `$HOME`), I think we could apply it to all builds that are using npm. Here is the [documentation](https://docs.npmjs.com/cli/v8/using-npm/config#environment-variables) on using env vars for config and it seems to work as expected:
```
$ npm_config_cache=x3 npm help ; echo $?
npm <command>
...
0
```
