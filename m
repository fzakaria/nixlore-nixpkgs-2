From: "dariof4" <dariof4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_nyxt_2.2.4_=E2=86=92_3-pre-release-3?=
Date: Wed, 24 May 2023 22:18:19 +0000
Message-ID: <217888.c1562000318@nixpkgs.nixlore.dev>
In-Reply-To: <217888@nixpkgs.nixlore.dev>
References: <217888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217888#issuecomment-1562000318
X-GitHub-Login: dariof4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I don't know much about Nix and its package definitions and, particularly, how it manages CL libraries. Still I may be able to provide some high-level tips, since I've spotted some issues with the definition @dariof4 wrote. @Ambrevar may have some clues too.
>
> Find the Guix package definition below. Notice that `libraries/nasdf` is deleted from the Nyxt sources. `nasdf` can be found at `https://github.com/atlas-engineer/ntemplate` and you need to point to the latest commit (not the latest release). I'm also sharing the Guix package definition for `nasdf` below.
>
> Nyxt will soon delete `library/nasdf` from its sources.

Thanks for the heads-up! I switched out the nasdf source from the nyxt repo to the ntemplate repo.
That branch is actually slightly out of date, in the end I was successfully able to get 3.0 to compile :-), but unfortunately it crashes on startup without opening any windows with this log:
```
ASDF could not load nasdf because Can't create directory /homeless-shelter.
While evaluating the form starting at line 10, column 0
  of #P"/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd":
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
Nyxt version 3.0.0
ASDF could not load nasdf because Can't create directory /homeless-shelter.
While evaluating the form starting at line 10, column 0
  of #P"/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd":
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
ASDF could not load nasdf because Can't create directory /homeless-shelter.
While evaluating the form starting at line 10, column 0
  of #P"/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd":
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
<INFO> [23:22:08] Source location: #P""
<INFO> [23:22:08] Listening to socket: #P"/run/user/1000/nyxt/nyxt.socket"

debugger invoked on a ASDF/PLAN:SYSTEM-OUT-OF-DATE in thread
#<THREAD tid=170346 "Nyxt finalize-window" RUNNING {1008510003}>:
  system nyxt is out of date

The current thread is not at the foreground,
SB-THREAD:RELEASE-FOREGROUND has to be called in #<SB-THREAD:THREAD tid=170331 "main thread" RUNNING {1008510553}>
for this thread to enter the debugger.
```
But, it works fine if I run it with `--failsafe` or with `--profile nofile`, I wonder if the `SYSTEM-OUT-OF-DATE` error is what's causing it, it seems like it tries to recomplie nyxt, but fails (maybe `<INFO> [23:22:08] Source location: #P""`  is related?).
Heres the log running with `--profile nofile` for reference:

    Log when running with --profile nofile
```
ASDF could not load nasdf because Can't create directory /homeless-shelter.
While evaluating the form starting at line 10, column 0
  of #P"/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd":
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
Nyxt version 3.0.0
ASDF could not load nasdf because Can't create directory /homeless-shelter.
While evaluating the form starting at line 10, column 0
  of #P"/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd":
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
ASDF could not load nasdf because Can't create directory /homeless-shelter.
While evaluating the form starting at line 10, column 0
  of #P"/nix/store/y7khybvbxy61jghhzqmqcjgbl7w90nkg-source/nyxt.asd":
;
; compilation unit aborted
;   caught 2 fatal ERROR conditions
<INFO> [00:03:56] Source location: #P""
<INFO> [00:03:56] Profile: "nofile"
<INFO> [00:03:56] Listening to socket: #P"/run/user/1000/nyxt/nyxt.socket"
Could not determine the accessibility bus address

** (process:2): WARNING **: 00:03:56.765: Failed to connect to bus: The given address is empty

** (process:2): WARNING **: 00:03:56.786: Failed to connect to bus: The given address is empty

** (WebKitWebProcess:2): WARNING **: 00:03:56.818: Can't connect to a11y bus: Error sending credentials: Error sending message: Broken pipe

** (WebKitWebProcess:2): WARNING **: 00:03:56.864: Can't connect to a11y bus: Error receiving data: Connection reset by peer

** (process:2): WARNING **: 00:03:56.896: Failed to connect to bus: The given address is empty

** (WebKitWebProcess:2): WARNING **: 00:03:56.980: Can't connect to a11y bus: Error receiving data: Connection reset by peer

** (process:2): WARNING **: 00:03:57.146: Failed to connect to bus: The given address is empty

** (WebKitWebProcess:2): WARNING **: 00:03:57.230: Can't connect to a11y bus: Error receiving data: Connection reset by peer
```
I wonder if using `sb-ext:save-lisp-and-die` instead of `asdf:make` is the reason, though I can't get `asdf:make` to work with nix :-(
Also, forgive if this is a dumb question, but what's the difference between `nyxt/gtk-application` and `nyxt/gi-gtk-application` :sweat_smile: ? I see that in the makefile it's `gi-gtk-application` while the 2.2.4 nyxt nix package used `gtk-application`.
I updated my branch (https://github.com/dariof4/nixpkgs/tree/nyxt-3 <https://github.com/dariof4/nixpkgs/tree/nyxt-3>) with the changes I made, forgive me if it's a bit messy, I plan on cleaning it up after getting nyxt fully working.
