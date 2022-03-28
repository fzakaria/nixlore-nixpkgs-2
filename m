From: "itsfarseen" <itsfarseen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unpack fails when there are two zip files in the srcs field of mkDerivation
Date: Mon, 28 Mar 2022 16:53:13 +0000
Message-ID: <166112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166112
X-GitHub-Login: itsfarseen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I was trying to take two zip files and produce a single package.
Specifically, I was trying to build a package that includes https://github.com/solana-labs/solana and https://github.com/solana-labs/bpf-tools.

Everything works fine when there is only one entry in the `srcs` field. As soon as I add two entries, unpack phase errors out.

**Steps To Reproduce**

Minimal repro: https://github.com/itsfarseen/repro-nix-multiple-src-zip

Error message:
```
$ nix build                                                                                                                                                                      13.854s 18:45
error: builder for '/nix/store/148aybzhywpnkh82p8fvdz3qd0n7k065-test.drv' failed with exit code 1;
       last 5 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/9kyiq086c7hvyvyzlk7azc9s7saw6kbc-source
       > unpacking source archive /nix/store/zsahrfi6qpblxpi8v0i92n8v9rl2ihjd-source
       > cp: cannot create directory 'source/zsahrfi6qpblxpi8v0i92n8v9rl2ihjd-source': Permission denied
       > do not know how to unpack source archive /nix/store/zsahrfi6qpblxpi8v0i92n8v9rl2ihjd-source
       For full logs, run 'nix log /nix/store/148aybzhywpnkh82p8fvdz3qd0n7k065-test.drv'.
```

In the error message, the following part doesn't make sense.
> cp: cannot create directory 'source/zsahrfi6qpblxpi8v0i92n8v9rl2ihjd-source': Permission denied

Why is the path not absolute here? 🤔

**Expected behavior**

Unpack phase should complete successfully. 
In the minimal repro, the other phases may fail because I haven't configured them.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0, NixOS, 22.05 (Quokka), 22.05pre363214.1d08ea2bd83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(farseen): `"home-manager-21.11, nixos-21.11-21.11.336646.d2caa937753"`
 - channels(root): `"nixos-22.05pre363214.1d08ea2bd83, home-manager-21.11, nixos-unstable-22.05pre363214.1d08ea2bd83"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````
```

**Additional context**
Nix flakes feature is enabled.

Was originally reported at https://github.com/NixOS/nix/issues/6331

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166112
