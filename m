From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.2.9 -> 2.2.10
Date: Sun, 13 Nov 2022 17:07:48 +0000
Message-ID: <200994.c1312778020@nixpkgs.nixlore.dev>
In-Reply-To: <200994@nixpkgs.nixlore.dev>
References: <200994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200994#issuecomment-1312778020
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying `nix-shell -I nixpkgs=https://github.com/hraban/nixpkgs/archive/sbcl-2.2.10.tar.gz -p sbcl`, I got the following error:
```
While evaluating the form starting at line 126, column 0
  of #P"/build/sbcl-2.2.10/contrib/sb-simd/../make-contrib.lisp":
Unhandled SIMPLE-ERROR in thread #<SB-THREAD:THREAD "main thread" RUNNING
                                    {10010A0123}>:
  Couldn't execute "/bin/cat": No such file or directory

Backtrace for: #<SB-THREAD:THREAD "main thread" RUNNING {10010A0123}>
0: (SB-DEBUG::DEBUGGER-DISABLED-HOOK #<SIMPLE-ERROR "Couldn't execute ~S: ~A" {10050EA543}> #<unused argument> :QUIT T)
1: (SB-DEBUG::RUN-HOOK *INVOKE-DEBUGGER-HOOK* #<SIMPLE-ERROR "Couldn't execute ~S: ~A" {10050EA543}>)
2: (INVOKE-DEBUGGER #<SIMPLE-ERROR "Couldn't execute ~S: ~A" {10050EA543}>)
3: (ERROR "Couldn't execute ~S: ~A" "/bin/cat" "No such file or directory")
4: (RUN-PROGRAM "/bin/cat" ("/build/sbcl-2.2.10/obj/from-self/contrib/sb-simd/module-setup.fasl" "/build
[...]
```
