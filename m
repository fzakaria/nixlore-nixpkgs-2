From: "wingdeans" <wingdeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: web-ext fails to start
Date: Tue, 19 Sep 2023 19:55:46 +0000
Message-ID: <256174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256174
X-GitHub-Login: wingdeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running web-ext results in an error due to not being able to find `git-rev-sync`. This is due to a branch that only runs when web-ext is built with `NODE_ENV=development`. This bug was introduced in #250477 with the switch away from the npm registry. A simple fix exports `NODE_ENV=production` as part of the `preBuild` hook.

Here is the relevant line from the `program.js` in the nix store:
```js
const defaultGlobalEnv = "development" || 'development';
```

Here is the same line from the npm registry (used by the old nix package):
```js
const defaultGlobalEnv = "production" || 'development';
```

### Steps To Reproduce
Reproduce by running any web-ext command:
```js
$ web-ext --help
node:internal/errors:496
    ErrorCaptureStackTrace(err);
    ^

Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'git-rev-sync' imported from /nix/store/pzqvm774id8cj7nslvpbd4lwywapmpbn-web-ext-7.6.2/lib/node_modules/web-ext/lib/program.js
    at new NodeError (node:internal/errors:405:5)
    at packageResolve (node:internal/modules/esm/resolve:887:9)
    at moduleResolve (node:internal/modules/esm/resolve:936:20)
    at defaultResolve (node:internal/modules/esm/resolve:1129:11)
    at nextResolve (node:internal/modules/esm/loader:163:28)
    at ESMLoader.resolve (node:internal/modules/esm/loader:835:30)
    at ESMLoader.getModuleJob (node:internal/modules/esm/loader:424:18)
    at ESMLoader.import (node:internal/modules/esm/loader:524:22)
    at importModuleDynamically (node:internal/modules/esm/translators:110:35)
    at importModuleDynamicallyCallback (node:internal/process/esm_loader:35:14) {
  code: 'ERR_MODULE_NOT_FOUND'
}
```

### Expected behavior
Output of fixed web-ext:
```
$ web-ext --help
Usage: web-ext.js [options] command
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256174
