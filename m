From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Studio 18 Beta
Date: Sat, 28 May 2022 08:43:39 +0000
Message-ID: <169901.c1140213778@nixpkgs.nixlore.dev>
In-Reply-To: <169901@nixpkgs.nixlore.dev>
References: <169901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169901#issuecomment-1140213778
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Studio 17 has been perfectly stable on NixOS for me, using a private derivation (https://gist.github.com/lukego/e9c5517b7edf82b98c38a01977a8aa73), but Studio 18 Beta 3 is segfaulting on startup:

```
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
18.0.0b.0014 Linux/Clang x86_64
Main thread starts: D5D4A700
0x7fa5d5d4a700 | Undefined            | INFO  | 2022-05-28 10:39:33,203 | --------------------------------------------------------------------------------
0x7fa5d5d4a700 | Undefined            | INFO  | 2022-05-28 10:39:33,204 | Loaded log config from /home/luke/.local/share/DaVinciResolve/configs/log-conf.xml
0x7fa5d5d4a700 | Undefined            | INFO  | 2022-05-28 10:39:33,204 | --------------------------------------------------------------------------------
/nix/store/42k1ja857mbrwwwh8f14cxkw5qnbhqjz-davinci-wrapper: line 3: 503299 Segmentation fault      (core dumped) /nix/store/fqywc845b5lmw5v6havyn6xbd9c8jijc-davinci-resolve-18.0b3/bin/resolve
```

Note: I'm majorly breaking NixOS taboo and doing `chmod -R a+w` on the main nix store path for Resolve Studio. That's to make the activation step work because Resolve wants to write its license activation file there. I accept the consequences since I don't have any other derivations that depend on Resolve Studio.
