From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add currently compiling package dirs to load-path
Date: Wed, 06 Jan 2021 23:18:29 +0000
Message-ID: <107777.c755773904@nixpkgs.nixlore.dev>
In-Reply-To: <107777@nixpkgs.nixlore.dev>
References: <107777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107777#issuecomment-755773904
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the great refactoring idea! Since setupHook expects a file name and not the file's contents, I had to sprinkle writeText in a few places. Let me know if this is a bad idea :) Even then, I believe the refactored approach is much cleaner.

I get a bunch of (error "Cannot find suitable directory for output in `comp...") errors when removing the --eval stanza. I believe this happens because addToEmacsNativeLoadPath tests if $nativeDir is a directory before it gets created by the native compilation process. I went ahead and created the directory manually, but I can revert that if you prefer.

As a data point, here's the number of compiled files in my configuration before and after this patch:

```
$ ls /nix/store/cjjg220sg767052s39z4967f16divazw-emacs-packages-deps/share/emacs/native-lisp/28.0.50-x86_64-pc-linux-gnu-98ea6c3cd3377ce4e7a0782a2e12f0e9/*.eln | wc -l
526

$ ls /nix/store/2r28p285qad5s43n0pp85rmjfz0xxv40-emacs-packages-deps/share/emacs/native-lisp/28.0.50-x86_64-pc-linux-gnu-98ea6c3cd3377ce4e7a0782a2e12f0e9/*.eln | wc -l
1158
```
