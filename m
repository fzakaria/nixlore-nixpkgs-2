From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Thu, 14 Jan 2021 15:21:07 +0000
Message-ID: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In gccemacs, installing packages using `elpa2nix-install-package` sometimes causes trampolines to be compiled even if we are not running `batch-native-compile`. This happens, for example, when a package does a toplevel `add-advice`. Since we do not have `EMACSNATIVELOADPATH` set up when installing packages (and I believe we do not want to have it set up because native compilation is supposed to be a separate step), there won't be an output directory for the compiled trampoline. This is blocking `emacsGcc` in the overlay, see https://github.com/nix-community/emacs-overlay/issues/74#issuecomment-758160258.

- Built on platform(s)
   - [x] NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109370
base-commit: 6a53f39aa3d763c1fdc05361429037ca59c923a9
