From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Mon, 24 Aug 2020 13:48:39 +0000
Message-ID: <94637.c679137374@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-679137374
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update on this:
* I have to fix merge conflicts on this.

* There's a change pending that will add the ability to set linker paths directly via an elisp variable, in https://github.com/emacs-mirror/emacs/tree/scratch/native-comp-gcc-driver-options (I'm building emacs against my changes).

* With that change, I have an outstanding change to make use of that facility, which allows native-comp emacs to run and compile elisp on Darwin.

* I also tried actioning @Mic92's suggestion of patching the libgccjit build process, but could not figure out a way yet to make it properly install the versioned dylib file and a symlink to it... something always clobbers that final symlink. As re-building libgccjit takes 3-4 hours each go-around and the problem occurs at the final install phase, I'd prefer to stick to installing the .so for now (as it works regardless of file name), and fix that build process in a follow-up PR.

I'll push changes to make this happen as soon as the scratch branch is on the native-comp feature branch, hopefully the next couple of days!
