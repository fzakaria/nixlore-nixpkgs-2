From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nyxt_2.2.4_=E2=86=92_3-pre-release-3?=
Date: Mon, 22 May 2023 01:27:22 +0000
Message-ID: <217888.c1556376765@nixpkgs.nixlore.dev>
In-Reply-To: <217888@nixpkgs.nixlore.dev>
References: <217888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217888#issuecomment-1556376765
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to package 3.0.0, I was able to fix the error @Vonfry got and make it start compiling the lisp files, but now I'm stuck at another error.
## Build Log
```
; wrote /build/source-patched/source/dom-tmpG6VFGMYP.fasl
; compilation finished in 0:00:00.448
; compiling file "NYXT:SOURCE;BUFFER.LISP.NEWEST" (written 01 JAN 1970 12:00:01 AM):

; wrote /build/source-patched/source/buffer-tmp4QIPRMOF.fasl
; compilation finished in 0:00:00.332

debugger invoked on a SB-INT:SIMPLE-PROGRAM-ERROR in thread
#<THREAD tid=430 "main thread" RUNNING {1001098073}>:
  PROMPTER:ACTIONS-ON-RETURN already names an ordinary function or a macro.

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [CONTINUE                     ] Replace the function binding
  1: [TRY-RECOMPILING              ] Recompile buffer and try loading it again
  2: [RETRY                        ] Retry
                                     loading FASL for #<CL-SOURCE-FILE "nyxt" "Core" "buffer">.
  3: [ACCEPT                       ] Continue, treating
                                     loading FASL for #<CL-SOURCE-FILE "nyxt" "Core" "buffer">
                                     as having been successful.
  4:                                 Retry ASDF operation.
  5: [CLEAR-CONFIGURATION-AND-RETRY] Retry ASDF operation after resetting the
                                     configuration.
  6: [ABORT                        ] Exit debugger, returning to top level.

(ENSURE-GENERIC-FUNCTION PROMPTER:ACTIONS-ON-RETURN :LAMBDA-LIST (SB-PCL::OBJECT))
0]
;
; compilation unit aborted
;   caught 1 fatal ERROR condition
;   printed 2 notes
```
(full log: https://0x0.st/HqPB.txt)
My progress is in this branch if anybody wants to try their hand at it: https://github.com/dariof4/nixpkgs/tree/nyxt-3
