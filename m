From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccl: 1.11.5 -> 1.12
Date: Mon, 10 Aug 2020 01:41:06 +0000
Message-ID: <94586.c671131390@nixpkgs.nixlore.dev>
In-Reply-To: <94586@nixpkgs.nixlore.dev>
References: <94586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94586#issuecomment-671131390
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As best I can tell from looking through the code, it seems to be that ccl wants to add custom dtrace-able points in its own codebase (particularly surrounding the entry/exit points of the garbage collector). Those are defined in [`probes.d`](https://github.com/Clozure/ccl/blob/v1.12/lisp-kernel/probes.d), which has `dtrace -h -s` called on it to generate a `probes.h` file at compile time so that the appropriate probes will be available in the resulting binary.

That `dtrace -h -s` call is what is failing with a permissions error. I found a few posts from people trying to compile other software that does this, where the solution they ended up with was to `chmod -s /usr/sbin/dtrace`, but that's not viable here of course. What I'm confused about is, how has the Darwin build not been failing for ccl 1.11.5? It has the same command in its Makefile, and I see it a few lines from the top of [the latest Hydra build log](https://nix-cache.s3.amazonaws.com/log/p5bgn0wlg5gjpqbmv3agbv0a9529s9ak-ccl-1.11.5.drv) without any errors. Maybe the hydra build servers have `/usr/sbin/dtrace` set to be executable by non-root users and @sikmir's environment doesn't? @sikmir, could you try building the existing ccl 1.11.5 from nixpkgs master to see if you get the same error?

If all else fails I suppose we can just patch out the dtrace-related stuff in the ccl source code, since it doesn't seem to be essential to the functionality of the program.

EDIT: May also be related to antivirus running on the system? (see https://github.com/rvm/rvm/issues/4313)
