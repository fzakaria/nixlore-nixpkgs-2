From: "osama-re" <osama-re@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] emacs: fix emacs packages with new fetchers
Date: Sun, 18 Sep 2022 10:00:02 +0000
Message-ID: <191769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191769
X-GitHub-Login: osama-re
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

#190863 fixed the updating problem but broke those packages.

###### Things done

- handle melpa new fetchers in libgenerated.nix
- updated melpa packages
- updated package-build (needed for building the new fetchers recipes)
- patched package-build to not use mtime (set to 0) when creating tarballs before building the package (needed after melpa/package-build@f032c80)

- tested
  - sourcehut fetcher (new)
    - autocrypt (multi-file package)
    - better-defaults (single-file package)
    - bbdb-csv-import (single-file package)
    - buffer-sets (single-file package)
  - codeberg fetcher (new)
    - chronometrist (multi-file package)
    - doc-show-inline (single-file package)
  - github
    - magit

- Built on platform(s)
  - [X] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/191769
base-commit: 2a0ed2ecb742933008ec50fed62ad15d2d623c9c
