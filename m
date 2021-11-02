From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchYarnDeps: git fetch not working on specific lockfile
Date: Tue, 02 Nov 2021 07:51:14 +0000
Message-ID: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
git fetch not working on specific lockfile

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build this
```
with (import ./. {});

let 
  src = fetchFromGitHub {
    owner = "chatwoot";
    repo = "chatwoot";
    rev = "03b1a3d045bbfc221bcf07c8155eccd2d0d88905";
    sha256 = "dJ3uG8wpuDGzPOZEgRCv1FHyU3pHch+sgsFRlaWxNjY=";
    fetchSubmodules = true;
    # rev = "v${version}";
  };
in
fetchYarnDeps {
    yarnLock = src + "/yarn.lock";
    sha256 = lib.fakeSha256;
}
```
Watch it fail as follows:
```
Error: hash mismatch, expected 7e8acadd10d7b932c0dc0bd0a18f804434f83517, got 3adb1f02d5b6054de0046e367c1d687b6cdf7aff
    at IncomingMessage.<anonymous> (/nix/store/ngdkv56l59jjp660j7fqbbkff42xx984-prefetch-yarn-deps/libexec/index.js:45:42)
    at IncomingMessage.emit (events.js:412:35)
    at endReadableNT (internal/streams/readable.js:1334:12)
    at processTicksAndRejections (internal/process/task_queues.js:82:21)
```
### Expected behavior
Fetches dependencies and throws error about invalid output hash (fakeSha256 so I can get the output hash)

### Additional context

The problem is with the git fetcher itself, which seems to ignore the revision part of the url (or does something else entirely wrong)

Changing the hash to the one the error message contains (in yarn.lock) causes the error to go away but yarn is subsequently unable to fetch from that lockfile so it must be a bug in fetchYarnDeps not yarn itself

### Notify maintainers
@yu-re-ka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144200
