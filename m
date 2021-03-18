From: "aisamu" <aisamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.GitAutoFixup: fix too long shebang under darwin
Date: Thu, 18 Mar 2021 23:25:13 +0000
Message-ID: <116799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116799
X-GitHub-Login: aisamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Similarly to https://github.com/NixOS/nixpkgs/issues/91419 and other, this package had a shebang line longer than 512 characters, making the invocation fail on OS X with an `exec format error`:
```sh
zsh: /Users/aisamu/.nix-profile/bin/git-autofixup: bad interpreter: /nix/store/f18m26x5d7xywdx12ni631j79d5k1kjw-perl-5.32.0/bin/perl -I/nix/store/f18m26x5d7xywdx12ni631j79d5k1kjw-perl-5.32.0/lib: exec format error
```

###### Things done

- Built on platform(s)
   - [x] macOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116799
base-commit: 733b33a07eac62a01f738f4bf15aa46b4c84168b
