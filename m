From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Sun, 05 Sep 2021 17:48:03 +0000
Message-ID: <89214.c913197318@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-913197318
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't quite understand your question though. What are system headers?

I mean files like `stdio.h` and `iostream`. I had to wrap the python interpreter to make things work (i.e. have the `clang.cindex` python module find those files). I used [nixpkgs clang-tools/wrapper](https://github.com/NixOS/nixpkgs/blob/d924c2327b5a0b083035c168549aa40685ed47a8/pkgs/development/tools/clang-tools/wrapper) as inspiration.

> Nevertheless I've just spent a few hours playing with your attempt and the only thing missing for the new package to be usable when put to buildPythonPackage.propagatedBuildInputs of other packages are metadata.

Yay!

But what metadata? My first thought was `meta.{homepage,license}` etc. but then it looks like you're talking about something different. Where did you put that `python -m pip --no-cache-dir install ...` command? Ah, you ran it manually? Why? Did you try `python3.pkgs.withPackages (ps: [ ps.libclang_12 ])`?
