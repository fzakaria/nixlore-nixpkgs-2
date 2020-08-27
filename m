From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Thu, 27 Aug 2020 00:48:05 +0000
Message-ID: <94637.c681197550@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-681197550
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's two follow-up items that still need a bit of work, but I don't think they stand in the way of getting this change mainlined for now (gccemacs builds & runs, which is better than what it did earlier):

* The Application bundle does not run - you see `emacs: dlopen(/nix/store/m8j1l3d71lc2qbh2ygp1idl47nf8rxz4-emacs-gcc-20200814.0/Applications/Emacs.app/Contents/MacOS/../eln-cache/x86_64-apple-darwin19.6.0-9cab85d51a8656a0/lisp-mode-0189ba85598c041b7504f0a916c04219-5bf5ce8701bca2b361b97967a6f95776.eln, 1): image not found`, indicating that a path is wrong (that file really does not exist under that path). Workaround is to run the `emacs` program, which brings up a GUI emacs as normal, but can't be pinned to the Dock.

* The libgccjit build process needs patching, as pointed out above; we're working around the problem here, but the build result really needs to be .dylib instead of .so.
