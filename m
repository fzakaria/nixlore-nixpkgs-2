From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 29 Apr 2022 17:55:36 +0000
Message-ID: <155851.c1113578004@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1113578004
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can change _which_ .asd files get loaded, but once an .asd file get loaded, _all_ systems from the file are going to get loaded from this file. And this is probably hard to work around.

Tested it a little bit, here are some results. I used:
```nix
 lispPackages_new.sbclWithPackages (p: 
   [ p.cl-async-base 
     p.cl-async-util 
     p.cl-async 
   ])
 ```
 as an example, because all three contain the `defsystem` forms of each other, they were just copied to create the "missing" `.asd`s.
```
* (require 'asdf)
("ASDF" "asdf" "UIOP" "uiop")

* (asdf:load-system 'cl-async-util)
T

* (asdf:system-source-directory 'cl-async-util)
#P"/nix/store/a66qzg4qgppbq1c9hwgl1hjy7gfxndc0-cl-async-util-20211020-git/"

* (asdf:load-system 'cl-async-base)
T

* (asdf:system-source-directory 'cl-async-util)
#P"/nix/store/a66qzg4qgppbq1c9hwgl1hjy7gfxndc0-cl-async-util-20211020-git/"
* (asdf:system-source-directory 'cl-async-base)
#P"/nix/store/x541kcj7sgv46vj5vr7832i76f3jz7km-cl-async-base-20211020-git/"

* (asdf:load-system 'cl-async)
T

* (asdf:system-source-directory 'cl-async)
#P"/nix/store/i386bh1i2c2aq9icd4nahi717f4dj9n9-cl-async-20211020-git/"
* (asdf:system-source-directory 'cl-async-base)
#P"/nix/store/x541kcj7sgv46vj5vr7832i76f3jz7km-cl-async-base-20211020-git/"
* (asdf:system-source-directory 'cl-async-util)
#P"/nix/store/a66qzg4qgppbq1c9hwgl1hjy7gfxndc0-cl-async-util-20211020-git/"
```
It breaks though when trying to load `cl-async` two times in a row, which is... weird:
```
* (require 'asdf)
("ASDF" "asdf" "UIOP" "uiop")
* (asdf:load-system 'cl-async)
T
* (asdf:load-system 'cl-async)
debugger invoked on a SB-INT:SIMPLE-FILE-ERROR in thread
#<THREAD "main thread" RUNNING {1004B88463}>:
  Error opening #P"/nix/store/x541kcj7sgv46vj5vr7832i76f3jz7km-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl":

    Read-only file system
0]
```
`(invoke-restart 'ASDF:CLEAR-CONFIGURATION-AND-RETRY)` makes it load, but no idea what are the consequences now.
