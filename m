From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Fri, 29 Apr 2022 20:07:01 +0000
Message-ID: <155851.c1113679670@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1113679670
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It breaks though when trying to load `cl-async` two times in a row, which is... weird:
>```
>* (require 'asdf)
>("ASDF" "asdf" "UIOP" "uiop")
>* (asdf:load-system 'cl-async)
>T
>* (asdf:load-system 'cl-async)
>debugger invoked on a SB-INT:SIMPLE-FILE-ERROR in thread
>#<THREAD "main thread" RUNNING {1004B88463}>:
>  Error opening #P"/nix/store/x541kcj7sgv46vj5vr7832i76f3jz7km-cl-async-base-20211020-git/src/util/package-tmpGHU3ALSV.fasl":
>
>    Read-only file system
>0]
>```
ASDF plan timestamps are slightly magical, and maybe cl-async does something during the load that ends up throwing off ASDF to decided the build plan is fresher than the output (even if _source files_ are older)
