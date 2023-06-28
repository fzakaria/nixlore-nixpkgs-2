From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage fails to build git dependencies
Date: Wed, 28 Jun 2023 02:06:19 +0000
Message-ID: <240243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240243
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm trying to package `pyright` with `buildNpmPackage`, but it fails when it tries to install a npm dependency which points to public git repository.

Pyright depends in jackspeak==2.1.4 which in turn depends on `"cliui": "github:isaacs/cliui#isaacs/esm-cjs-consistency"`.

When I try to build the expression below, it fails with:
```shell
...
ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
Unfortunately, using neither `makeCacheWritable`, nor `npmFlags` help.

With the `--verbose` flags, it seems to be that `prefetch-npm-deps` didn't handle the git repository correctly, and `npm ci` tries to refetch it, hence it fails on nix sandbox.
```shell
...
Installing dependencies
npm verb cli /nix/store/8lmzw9jisghs9kih9xqxk5cypn6d678z-nodejs-18.16.1/bin/node /nix/store/8lmzw9jisghs9kih9xqxk5cypn6d678z-nodejs-18.16.1/bin/npm
npm info using npm@9.5.1
npm info using node@v18.16.1
npm verb logfile could not create logs-dir: Error: EACCES: permission denied, mkdir '/nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps/_logs'
npm verb title npm ci
npm verb argv "ci" "--loglevel" "verbose" "--ignore-scripts" "--omit" "optional"
npm verb logfile logs-max:10 dir:/nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps/_logs/2023-06-28T01_48_33_215Z-
npm verb logfile could not be created: Error: ENOENT: no such file or directory, open '/nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps/_logs/2023-06-28T01_48_33_215Z-debug-0.log'
npm verb logfile no logfile created
npm verb stack Error: EACCES: permission denied, mkdir '/nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps/_cacache/tmp'
npm verb cwd /private/tmp/nix-build-pyright-1.1.316.drv-1/source
npm verb Darwin 20.6.0
npm verb node v18.16.1
npm verb npm  v9.5.1
npm ERR! code EACCES
npm ERR! syscall mkdir
npm ERR! path /nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps/_cacache/tmp
npm ERR! errno -13
npm verb Error: EACCES: permission denied, mkdir '/nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps/_cacache/tmp' 
npm ERR! 
npm ERR! Your cache folder contains root-owned files, due to a bug in
npm ERR! previous versions of npm which has since been addressed.
npm ERR! 
npm ERR! To permanently fix this problem, please run:
npm ERR!   sudo chown -R 301:30000 "/nix/store/nhs2z4k96x9yafy454vc8mxww2wj1h5q-pyright-1.1.316-npm-deps"
npm verb exit -13
npm verb unfinished npm timer reify 1687916913847
npm verb unfinished npm timer reify:unpack 1687916913969
npm verb unfinished npm timer reifyNode:node_modules/jackspeak/node_modules/cliui 1687916913984
npm verb code -13
...
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following expression:
   ``` nix
   { lib, buildNpmPackage, fetchFromGitHub }:

   buildNpmPackage rec {
     pname = "pyright";
     version = "1.1.316";

     src = fetchFromGitHub {
       owner = "microsoft";
       repo = "pyright";
       rev = version;
       hash = "sha256-o4SErHXbnL+glnHmZ1ZEeDqnoh7DptJ2h0hzxqjMFBE=";
     };

     npmDepsHash = "sha256-NVcjgQqB48I3Vxkl86+JoEQW+w+NAsoeToXUC/Lb3iY=";

     forceGitDeps = true;

     npmInstallFlagsArray = [
       "--omit=optional"
     ];
   }
   ```
2. it fails

### Expected behavior
buildNpmPackage/prefetch-npm-deps should handle git dependencies

### Screenshots

### Additional context

### Notify maintainers
@winterqt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs-22.05pre335126.391f93a83c3"`
 - nixpkgs: `/Users/marsam/code/nix-config/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240243
