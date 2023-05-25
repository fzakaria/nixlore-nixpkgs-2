From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nyxt_2.2.4_=E2=86=92_3-pre-release-3?=
Date: Thu, 25 May 2023 15:51:35 +0000
Message-ID: <217888.c1563138801@nixpkgs.nixlore.dev>
In-Reply-To: <217888@nixpkgs.nixlore.dev>
References: <217888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217888#issuecomment-1563138801
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > what's the difference between nyxt/gtk-application and nyxt/gi-gtk-application
> 
> GI stands for GObject Introspection. They're similar, but `gi-gtk-application` should be used.

Okay! I'll package gi-gtk-application then.
> > I wonder if using sb-ext:save-lisp-and-die instead of asdf:make is the reason, though I can't get asdf:make to work with nix
> 
> Could you explain why it doesn't work with `asdf:make`?
> > it seems like it tries to recomplie nyxt, but fails
> 
> It does seem like it. But I don't understand why this is being done. The package definition should be able to generate the Nyxt binary, and then invoking `nyxt` should just work. It seems that, in the way you're packaging Nyxt, calling `nyxt` triggers re-compiling CL systems. It may be because it sees that the modification date of `/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd` is newer than the modification date of other source library files it depends on.

Welp, this got me to take another look at it, and that was the problem after all! for some reason it works with `asdf:make` but not with `sb-ext:save-lisp-and-die`, thankfully I was able to get `asdf:make` working! The way I understand it is that `asdf:make` compiles the file into the source directory where the .asd file is located, which is in the nix store (which is immutable), so the build would fail, but there existed a function to compile lisp programs that write to the source dir (`build-with-compile-into-pwd`) that I didn't think about till today, using it makes `asdf:make` work correctly, and using `asf:make` makes nyxt work perfectly! :tada: 

Though it is a bit of an hack, since `build-with-compile-into-pwd` builds the derivation twice, so it build nyxt once and compiles correctly, then it tries to build it again and fails due to not being able to write the compiled file, but then it uses the copied compiled file from the first build to corretly install nyxt.
There might be a better way to go about using `asdf:make`, but I haven't found any so far.

> I'm wildly trying to shoot in the dark, sorry! Probably I'm not making much sense.

Thanks for helping, it got me to take another look at the problem and find a solution :-)
I'll start working on the pr soon (the branch is updated and should be functional if anybody wants to try using it now: https://github.com/dariof4/nixpkgs/tree/nyxt-3).
