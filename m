From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Jan 2022 11:36:51 +0000
Message-ID: <155851.c1017409262@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1017409262
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had problems with copying generated definitions. They are almost the same as the manually specified ones, with the exception that when building a system like `cl-async-util` which definition of is in `cl-async.asd`, a file `cl-async-util.asd` is created first. `asd`'s other than the name of the system being built are removed to prevent runtime references to uncompiled sytems, so without such a hack systems like this `cl-async-util`  were unloadable. 

Now that  I think about it it would have to be the same for the manual package, but I haven't had such a package yet. So in that case the ql imported things is just a way to save a lot of typing.
