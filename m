From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.buildNpmPackage fails to build registry correctly
Date: Mon, 10 Apr 2023 15:17:02 +0000
Message-ID: <225586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225586
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `nixpkgs.buildNpmPackage` function fails to build a project correctly. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following lock file: https://gist.github.com/jmgilman/c23c402c72eb37189272fdf5f7f83d75
2. Attempt to build the project
3. Encounter the following error: `Error: https://registry.npmjs.org/js-sha3/-/js-sha3-0.8.0.tgz: Dns Failed: resolve dns name 'registry.npmjs.org:443': failed to lookup address information: Temporary failure in name resolution`

### Expected behavior
I expected the package to build.

### Screenshots
N/A

### Additional context
From my limited understanding of what this function is doing, it appears that the `js-sha3` dependency is not getting included in the temporary registry being built by Nix. However, in the lockfile, the package is present with the correct hash. So I don't understand why it's being excluded. 

If I do:

```
prefetch-npm-deps package-lock.json test
cd test && rg js-sha3
```

I get:

```
index-v5/80/06/e41f0acca6be1089915451a87af0b055580cecf7426629fbe15f38777d98
1:1a73d9a4090e769c4057654d15de3441509cf706      {"key":"make-fetch-happen:request-cache:https://registry.npmjs.org/js-sha3/-/js-sha3-0.8.0.tgz","integrity":"sha512-gF1cRrHhIzNfToc802P800N8PpXS+evLLXfsVpowqmAFR9uwbi89WvXg2QspOmXL8QL86J4T1EpFu+yUkwJY3Q==","time":0,"size":14762,"metadata":{"url":"https://registry.npmjs.org/js-sha3/-/js-sha3-0.8.0.tgz","options":{"compress":true}}}
```

If I understand, this means the package is in the local cache, and the URL is valid.

### Notify maintainers
@winterqt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225586
