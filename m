From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNpmPackage: tries to install axios but it's not in the npmDeps causing `ENOTCACHED`
Date: Thu, 07 Sep 2023 15:59:04 +0000
Message-ID: <253879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253879
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
```
Validating consistency between /private/tmp/nix-build-appium-2.1.3.drv-0/source/package-lock.json and /nix/store/vlwmmbrinlmpcq0d7829v1bdr8j39ypg-appium-2.1.3-npm-deps/package-lock.json
Installing dependencies
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/axios failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/vlwmmbrinlmpcq0d7829v1bdr8j39ypg-appium-2.1.3-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won't help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ "--legacy-peer-deps" ]`
```
Grep confirms the dep is preset in both lock files but not in `npm-deps/_cacache/index-v5`.

### Steps To Reproduce
```Nix
{ buildNpmPackage, fetchFromGitHub, lib }:

buildNpmPackage rec {
  pname = "appium";
  version = "2.1.3";

  src = fetchFromGitHub {
    owner = pname;
    repo = pname;
    rev = "${pname}@${version}";
    hash = "sha256-+UE6XK9gxPRm5eRl5RXQnWEjkBD7jwaw/o+4TmiJhIA=";
  };

  npmDepsHash = "sha256-4ji2We7DzduaT3FMHUqhWDyXj8QlvQvc2D91ATl9yd4=";
}
```
### Notify maintainers

@winterqt @lilyinstarlight

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

e56990880811a451abd32515698c712788be5720

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253879
