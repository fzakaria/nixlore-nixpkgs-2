From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve: 17.4.3 -> 18.1.4
Date: Thu, 29 Jun 2023 23:14:05 +0000
Message-ID: <240549.c1613909229@nixpkgs.nixlore.dev>
In-Reply-To: <240549@nixpkgs.nixlore.dev>
References: <240549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240549#issuecomment-1613909229
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, after adding dbus and dependencies from @BKSalman gist https://gist.github.com/BKSalman/53dc4a4bd3eb3989f88ce25b66d82853

it runs

```
nvidia-offload ./result/bin/davinci-resolve
ActCCMessage Already in Table: Code= c005, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c006, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= c007, Mode= 13, Level=  1, CmdKey= -1, Option= 0
ActCCMessage Already in Table: Code= 2282, Mode=  0, Level=  0, CmdKey= 8, Option= 0
PnlMsgActionStringAdapter Already in Table: Code= 615e, Mode=  0, Level=  0, CmdKey= -1, Option= 0
log4cxx: No appender could be found for logger (BtCommon).
log4cxx: Please initialize the log4cxx system properly.
QSocketNotifier: Can only be used with threads started with QThread
18.1.4.0009 Linux/Clang x86_64
Main thread starts: 17A19800
log4cxx: setFile(./logs/rollinglog.txt,true) call failed.
log4cxx: IO Exception : status code = 30
0x7f7117a19800 | Undefined            | INFO  | 2023-06-29 17:44:16,032 | --------------------------------------------------------------------------------
log4cxx: No output stream or file set for the appender named [RollLogAppender].
0x7f7117a19800 | Undefined            | INFO  | 2023-06-29 17:44:16,033 | Loaded log config from /home/yuu/.local/share/DaVinciResolve/configs/log-conf.xml
0x7f7117a19800 | Undefined            | INFO  | 2023-06-29 17:44:16,033 | --------------------------------------------------------------------------------
Resolve communication is open and waiting..
Accepted new client
Socket disconnected
```

![Davinci Resolve 18.1.4)](https://github.com/NixOS/nixpkgs/assets/86538850/c6b190a9-82d4-4a6d-a36b-9dc82cbb4950)


Full `let-env 'NIXPKGS_ALLOW_UNFREE' = 1; nix build --print-build-logs --impure '/mnt/pro/dev/org.nixos/nixpkgs/davinci-resolve#davinci-resolve'` log
[davinci.log](https://github.com/NixOS/nixpkgs/files/11911080/davinci.log)
