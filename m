From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix fails with latest github runner
Date: Thu, 20 Apr 2023 13:50:18 +0000
Message-ID: <227269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227269
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On the latest github-runner with https://github.com/NixOS/nixpkgs/pull/218455, nix no longer works.
Any action involving a nix invocation fails with:
```
 nix: /nix/store/qbgfsaviwqi2p6jr7an1g2754sv3xqhn-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/hbr5j4sd0rrdlh9hybzsiglvnf2j80la-nix-2.13.3/lib/libnixstore.so)
nix: /nix/store/qbgfsaviwqi2p6jr7an1g2754sv3xqhn-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/hbr5j4sd0rrdlh9hybzsiglvnf2j80la-nix-2.13.3/lib/libnixutil.so)
nix: /nix/store/qbgfsaviwqi2p6jr7an1g2754sv3xqhn-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/qzwkqci458jd61ibkbxdis5y0llf7d7x-aws-sdk-cpp-1.11.37/lib/libaws-cpp-sdk-transfer.so)
nix: /nix/store/qbgfsaviwqi2p6jr7an1g2754sv3xqhn-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/qzwkqci458jd61ibkbxdis5y0llf7d7x-aws-sdk-cpp-1.11.37/lib/libaws-cpp-sdk-core.so)
nix: /nix/store/qbgfsaviwqi2p6jr7an1g2754sv3xqhn-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/k6yi1zf6xd0j5ciza0268idx0yn14sh1-aws-crt-cpp-0.19.8/lib/libaws-crt-cpp.so)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and run github-runner after https://github.com/NixOS/nixpkgs/pull/218455/commits/ab0eeaaa3687263741fcd5307587bd4be1902e48
2. Use a github action that involves running nix

### Workaround
posted by @domenkozar here https://github.com/NixOS/nixpkgs/pull/218455#issuecomment-1488492156 :
> FYI: This broke using Nix, as it added LD_LIBRARY_PATH to /var/lib/github-runner/xxx/.env. Removing it and restarting the github-runner fixes it.

### Expected behavior
We should be able to use nix in a github runner action. Actions were working in previous versions

### Notify maintainers
@veehaitch @IvarWithoutBones @Kranzes

@domenkozar (who reported the same issue in the PR thread

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227269
