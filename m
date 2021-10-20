From: "NaoPross" <NaoPross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNURadio gr_modtool is broken
Date: Wed, 20 Oct 2021 22:17:08 +0000
Message-ID: <142428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142428
X-GitHub-Login: NaoPross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`gr_modtool` is a part of `nixpkgs.gnuradio` that is used to create custom "out of tree blocks" for GNU Radio. The script crashes because it cannot read a file somewhere (?).

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ nix-shell -p gnuradio python3Packages.setuptools --run "gr_modtool newmod test"
```
PS: without `python3Packages.setuptools` it won't work at all, which is also incorrect.

### Expected behavior
Expected: An environment for gnuradio module developement is created in a directory `gr-test`. But instead it creates a directory, copies a few files and then crashes with:
```
Creating out-of-tree module in ./gr-test...
Traceback (most recent call last):
  File "/nix/store/0xcw4a0c18xmky4va4an70z5w43w6a8p-gnuradio-wrapped-3.9.2.0/lib/python3.8/site-packages/gnuradio/modtool/core/newmod.py", line 67, in run
    shutil.copyfile(os.path.join(gr.prefix(), 'share', 'gnuradio', 'clang-format.conf'),
  File "/nix/store/32q6ryrb860sksdi1al5djg3pgcpq92l-python3-3.8.11/lib/python3.8/shutil.py", line 264, in copyfile
    with open(src, 'rb') as fsrc, open(dst, 'wb') as fdst:
PermissionError: [Errno 13] Permission denied: './gr-test/.clang-format'
...
```

### Additional context
I am a nix noob.

### Notify maintainers
@doronbehar @bjornfor @fpletz 

### Metadata
```console
~/d/s/h/m/S/F/src (master|…) $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.66, NixOS, 21.05.3294.3397f0ede9e (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.3294.3397f0ede9e"`
 - channels(npross): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142428
