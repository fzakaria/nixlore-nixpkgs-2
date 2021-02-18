From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: precompile all trampolines
Date: Thu, 18 Feb 2021 12:50:28 +0000
Message-ID: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative solution to the `emacs-git-commit` compilation problem (described at https://github.com/nix-community/emacs-overlay/issues/110, https://github.com/nix-community/emacs-overlay/issues/74#issuecomment-758160258), which I previously tried to fix in #109370 by disabling trampoline generation. The Elisp was taken from https://debbugs.gnu.org/cgi/bugreport.cgi?bug=44238#8.

Since trampolines are only generated for primitives, this patch stores them at the same location used by the base emacs build (`/nix/store/*-emacs-gcc-VERSION/lib/emacs/28.0.50/native-lisp`). On my 6 year old laptop, generation takes about 10 minutes to run. The `native-lisp` folder increases from 131MB to 158MB (1331 extra files, all around 20KB).

cc @tadfisher @acowley

- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113592
base-commit: ad4db3f4d8ae54482c63c31c14921cb73953548d
