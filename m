From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?fetchurl_can=E2=80=98t_be_used_to_download_files_(like_the_nix-?= =?utf-8?q?index_database)_which_contain_hashes_in_the_closure_of_fetchurl?=
Date: Tue, 14 Jun 2022 15:51:32 +0000
Message-ID: <177660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177660
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I encounter an `error: unexpected end-of-file` when downloading a binary file with fetchurl.

Bisection shows that this probably a regression introduced by https://github.com/NixOS/nixpkgs/pull/172962.

All this happens in my checkout of nixpkgs:

```commandline
❯ git log --oneline | head -n2
1d44ac176ce treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
39a2f446959 Merge staging-next into staging
```
### Steps To Reproduce

After commit:
```
❯ git checkout 1d44ac176ce
Previous HEAD position was 39a2f446959 Merge staging-next into staging
HEAD is now at 1d44ac176ce treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
❯ nix-build -E 'with import ./. {}; fetchurl  { url = "https://github.com/maralorn/nix-index-database/releases/download/2022-06-14/index-x86_64-linux"; sha256 = ""; }'
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/8m7rh978gmqhj1yfs8sq76hgxcyzvnxk-index-x86_64-linux.drv
building '/nix/store/8m7rh978gmqhj1yfs8sq76hgxcyzvnxk-index-x86_64-linux.drv'...

trying https://github.com/maralorn/nix-index-database/releases/download/2022-06-14/index-x86_64-linux
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 42.6M  100 42.6M    0     0  24.3M      0  0:00:01  0:00:01 --:--:-- 29.2M
error: unexpected end-of-file
```

### Expected behavior

Before commit:
```
❯ git checkout 39a2f446959
Previous HEAD position was 1d44ac176ce treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
HEAD is now at 39a2f446959 Merge staging-next into staging
❯ nix-build -E 'with import ./. {}; fetchurl  { url = "https://github.com/maralorn/nix-index-database/releases/download/2022-06-14/index-x86_64-linux"; sha256 = ""; }'
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/pwhd6xkxyjw6vhwslp121acgqfhcxck1-index-x86_64-linux.drv
building '/nix/store/pwhd6xkxyjw6vhwslp121acgqfhcxck1-index-x86_64-linux.drv'...

trying https://github.com/maralorn/nix-index-database/releases/download/2022-06-14/index-x86_64-linux
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 42.6M  100 42.6M    0     0  20.8M      0  0:00:02  0:00:02 --:--:-- 28.2M
error: hash mismatch in fixed-output derivation '/nix/store/pwhd6xkxyjw6vhwslp121acgqfhcxck1-index-x86_64-linux.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-LAU2aqk0GRIY5rfigwQ23l3PuEOoqhCg59fTsT7GH4U=
```

The hash mismatch is the expected behavior. It means that the download went well until this point.

### Additional info

nix-index-databases are binary blobs. I tried different ones and got the same error. strangely the error does not happen when downloading the darwin nix-index-database.

### Notify maintainers

@siraben @Artturin @SuperSandro2000 @Mindavi

I currently have the bisect cached on my system, so I can gladly test different things, if required.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.03pre260787.56bb1b0f7a3"`
 - channels(maralorn): `""`
 - nixpkgs: `/etc/nix-path/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177660
