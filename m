From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules-new: strip any unrelated defsystem from the .asd
Date: Thu, 20 Oct 2022 16:42:26 +0000
Message-ID: <196818.c1285857132@nixpkgs.nixlore.dev>
In-Reply-To: <196818@nixpkgs.nixlore.dev>
References: <196818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196818#issuecomment-1285857132
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the tracking (maybe), and you're right I see that in QL, too:
```
* (ql:system-apropos "cl-async")
#<SYSTEM cl-async / cl-async-20211020-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-await / cl-async-await-20201016-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-base / cl-async-20211020-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-future / cl-async-future-20150113-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-repl / cl-async-20211020-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-ssl / cl-async-20211020-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-test / cl-async-20211020-git / quicklisp 2022-07-08>
#<SYSTEM cl-async-util / cl-async-20211020-git / quicklisp 2022-07-08>
```
But QL makes a distinction between systems it tracks, and systems you can include top-level:
```
* (ql:quickload "cl-async-util")
To load "cl-async-util":
  Load 6 ASDF systems:
    bordeaux-threads cffi cl-libuv cl-ppcre fast-io vom
  Install 1 Quicklisp release:
    cl-async
; Loading "cl-async-util"

debugger invoked on a ASDF/FIND-COMPONENT:MISSING-COMPONENT in thread
#<THREAD "main thread" RUNNING {10046081E3}>:
  Component "cl-async-util" not found

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [RETRY                        ] Retry ASDF operation.
  1: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  2:                                 Retry ASDF operation.
  3:                                 Retry ASDF operation after resetting the
                                     configuration.
  4: [ABORT                        ] Give up on "cl-async-util"
  5: [REGISTER-LOCAL-PROJECTS      ] Register local projects and try again.
  6:                                 Exit debugger, returning to top level.

((:METHOD ASDF/OPERATE:OPERATE (SYMBOL T)) ASDF/LISP-ACTION:LOAD-OP "cl-async-util" :VERBOSE NIL) [fast-method]
; File has been modified since compilation:
;   SYS:CONTRIB;ASDF;ASDF.LISP.NEWEST
; Using form offset instead of character position.

   source: (ERROR 'MISSING-COMPONENT :REQUIRES COMPONENT)
0]
```
This seems like a sensible choice, given that `cl-async` doesn't intend for that system to be included in the first place. If nothing else, at the very least we're exposing internals.

More poignantly, the problem that this PR addresses, is _precisely_ because of `cl-async-base` and `cl-async-utils` being separate Nix systems, with their own .asd files, etc. That is not something QL does.

Why do we need to expose those individual packages, unlike QL? Instead of offering one single top-level nix package per QL package (`cl-async`), pre-compiling all its "private" packages (`cl-async-util`, `cl-async-base`) as necessary, and let ASDF automatically find those dependent systems in that top-level package? If I understand it correctly, that's how QL does it.

I imagine it would obviate the need for this PR, and maybe even all that .asd-file rewriting code that currently lives atop `imported.nix` (the code which this PR extends).

@Uthar might have more thoughts on this
