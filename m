From: "dhasial" <dhasial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build conflict after trying to install different versions of java
Date: Sun, 10 Sep 2023 22:14:47 +0000
Message-ID: <254459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254459
X-GitHub-Login: dhasial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Tried to install different versions of java from nixpkgs-unstable, got build conflict instead. I may well just be misunderstanding something.

**Steps To Reproduce**

1. Install nix via arch's `pacman`
2. Add unstable channel
3. Do `nix-env -iA nixpkgs.graalvm17-ce` successfully.
4. Then attempt to install two other java versions with `nix-env -iA nixpkgs.jdk17 nixpkgs.jdk8`
5. Get  [the following output](https://gist.github.com/dhasial/d32abfe973e21d14ec9a3310f59a7c09) (except for the unrelated error on the top two lines)

This occurs regardless of what order I try to install `nixpkgs.jdk17` `nixpkgs.jdk8` in.

**Expected behavior**

Expect to be able to install different versions of packages which contain what would ordinarily be conflicting files.


### Metadata
```
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/896332rjx4f470lksz06l7vanb6b9j2k-nix-info
copying path '/nix/store/896332rjx4f470lksz06l7vanb6b9j2k-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.1-1-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/valence/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254459
