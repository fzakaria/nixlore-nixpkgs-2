From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: strip any unrelated defsystem from the .asd
Date: Thu, 20 Oct 2022 15:40:21 +0000
Message-ID: <196818.c1285772124@nixpkgs.nixlore.dev>
In-Reply-To: <196818@nixpkgs.nixlore.dev>
References: <196818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196818#issuecomment-1285772124
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with how the graph is construced, but when I look at the quicklisp package dump "http://beta.quicklisp.org/dist/quicklisp/2022-07-08/releases.txt" I see the following entries for `cl-async`:

```
cl-async http://beta.quicklisp.org/archive/cl-async/2021-10-20/cl-async-20211020-git.tgz 57447 0e0cd11758e93a91b39ad726fb1051cc f32ba3f52003d06900086ec3a998bdc1d54816ea cl-async-20211020-git cl-async-repl.asd cl-async-ssl.asd cl-async-test.asd cl-async.asd
cl-async-await http://beta.quicklisp.org/archive/cl-async-await/2020-10-16/cl-async-await-20201016-git.tgz 14628 66d91f98068c3e9c57274f291bbf13fd 0728371bd39642b3d703378c21477c85a6bbfa4a cl-async-await-20201016-git cl-async-await.asd
cl-async-future http://beta.quicklisp.org/archive/cl-async-future/2015-01-13/cl-async-future-20150113-git.tgz 5719 961dbcb0bad3515ac7170f96dfd626ef 50751c2b573e0323f4c4687427df1d15b901cc38 cl-async-future-20150113-git cl-async-future.asd
```

The `cl-util` and `cl-base` packages are *not* loadable via quicklisp, because they're essentially internal to `cl-async`. You also can't `(ql:quickload "cl-async-base")`.

It seems like we're fighting quicklisp and the individual packages by delving into their internal package structure and managing it with nix, too. I understand the dependency tracking, but maybe we should only expose top-level packages which are importable by quicklisp, too? I suspect nobody actually wants to import those internal packages in actual code, and they're only here to follow the (internal) dependency chain?

I wonder if this might be the source of our worries with mucking about with the .asd files, too (the renaming etc).

E.g., this very module we're commenting on, `lisp-modules-new`, also contains lisp code. It defines many systems, one for each file, which all include each other. They're not defined in individual .asd files, but top-level per package, but that seems like an implementation detail?

But this is all conjecture, I'd be very curious to learn from the original author.
