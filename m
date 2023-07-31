From: "frobware" <frobware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Mon, 31 Jul 2023 20:30:05 +0000
Message-ID: <246203.c1659118732@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1659118732
X-GitHub-Login: frobware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, `nix build 'github:adisbladis/nixpkgs/emacs29#emacs'` succeeds for me on `aarch64-darwin`, including normal startup afterwards. So not sure where the reference above about failures on this arch came from.

Built first time for me on `aarch64-darwin` too:

```
% uname -a
Darwin mba 22.6.0 Darwin Kernel Version 22.6.0: Wed Jul  5 22:22:52 PDT 2023; root:xnu-8796.141.3~6/RELEASE_ARM64_T8103 arm64 arm Darwin

% nix build 'github:adisbladis/nixpkgs/emacs29#emacs' |& nom

% ./result/bin/emacs-29.1 --batch --eval '(progn (princ system-configuration-options) (kill-emacs))'

--prefix=/nix/store/vasvsppn4zsziwr4hfmpnsajjck8sgms-emacs-29.1 --disable-build-details --with-modules --disable-ns-self-contained --with-ns --with-native-compilation --with-tree-sitter
```

I also rebuilt all my packages via:

```elisp
(defun aim/elpaca-native-comp-rebuild ()
  "native-compile ~/.emacs/elpaca/builds"
  (interactive)
  (setq native-comp-async-jobs-number 8)
  (native-compile-async (expand-file-name "elpaca/builds" user-emacs-directory) 'recursively))
```

```console
% ls -trl ~/.emacs.d/eln-cache
total 0
drwxr-xr-x 292 aim staff  9344 May  7 23:55 28.2-3de7ef76
drwxr-xr-x 292 aim staff  9344 May 15 11:08 28.2-40f6d145
drwxr-xr-x   5 aim staff   160 Jun  3 22:25 28.2-7ae05b16
drwxr-xr-x 298 aim staff  9536 Jun  3 23:03 28_3-881844cb
drwxr-xr-x  14 aim staff   448 Jun 19 18:16 28.2-6b9b9b29
drwxr-xr-x 305 aim staff  9760 Jul 25 20:34 29_0_91-4e517c6d
drwxr-xr-x 389 aim staff 12448 Jul 29 10:52 29_1-419c4759
drwxr-xr-x 456 aim staff 14592 Jul 30 18:50 29.0.92-9315583a
drwxr-xr-x 265 aim staff  8480 Jul 31 21:24 29.1-736645da
```

and running the newly built emacs-29.1 for 10 minutes or so seems fine.
