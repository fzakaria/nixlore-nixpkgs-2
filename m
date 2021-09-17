From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Fri, 17 Sep 2021 23:30:33 +0000
Message-ID: <128749.c922133240@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-922133240
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To move this forward, I have removed the `exposeBin` functionality and rebased the PR. Additionally, the following changes were made:

- The value of `production` is embedded in the output path, to alleviate the problem caused by forgetting to change the hash in this simple case so that it's guaranteed to cause a visible failure.
- `package.json` and `package-lock.json` are now injected into the output, so the consumer can ensure that the packages match the source it's building. As @roberth has pointed out, changes like this will silently break existing users, so we must ensure that the default behavior can satisfy most usecases and be expected to remain unchanged for the foreseeable future.

For the missing output problem, an issue should be created for Nix, once we figure out a minimal repro example.

---

I looked a bit more into the tarball reproducibility issue that @happysalada and @yu-re-ka mentioned, and it appears that the only differences come down to the permissions of the symlinks in the tar. For example:

```
│ │ -lrwxrwxrwx   0        0        0        0 1970-01-01 00:00:01.000000 node_modules/restify/node_modules/.bin/semver -> ../semver/bin/semver.js
│ │ +lrwxr-xr-x   0        0        0        0 1970-01-01 00:00:01.000000 node_modules/restify/node_modules/.bin/semver -> ../semver/bin/semver.js
```
(`-` is what I got, and `+` is @happysalada's tarball)

For reference, I'm using ZFS as my filesystem.
