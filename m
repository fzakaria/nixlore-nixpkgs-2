From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Fri, 17 Sep 2021 16:03:05 +0000
Message-ID: <94032.c921910451@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-921910451
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you're right: I tried creating that directory manually (relative to my own working dir) before but it didn't help, but your second guess was correct: `pwdx` shows that `resolve` will change directories to its own nix derivation once it starts:

```
; pwdx 85155
85155: /nix/store/7jvp10rlf867yg3d93q69zdj3938710r-davinci-resolve-17.2.1
```

Well, I'm not sure what to do about that (at least not in any nice way) – can we somehow prevent a binary from entering the nix store if we can't really change it / don't have its source?

In the meantime: if I copy the entire davinci derivation to outside the nix store, make that writable, and then run `resolve` from within the fhsenv by hand, I get the following:

```
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
log4cxx: No appender could be found for logger (BtCommon).
log4cxx: Please initialize the log4cxx system properly.
```

and `pwdx` still shows it entering the nix store, though I'm not sure where it got the path from — `grep`, at least, doesn't find any mentions of the derivation's hash within davinci resolve …
