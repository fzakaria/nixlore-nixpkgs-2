From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: Fix cross compilation and allow disable of SDL
Date: Sat, 09 Sep 2023 19:07:12 +0000
Message-ID: <253638.c1712580394@nixpkgs.nixlore.dev>
In-Reply-To: <253638@nixpkgs.nixlore.dev>
References: <253638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253638#issuecomment-1712580394
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like that broke darwin

```
timer-3.2 ERR TimerHandlerEventProc procedure: multiple timers
/private/tmp/nix-build-jimtcl-0.82.drv-0/source/tests/timer.test:61:Error test failure
Expected: {80 {80 240} {80 240 400}}
Got     : {80 {80 240 400} {80 240 400}}
```

Looks like this could be a bug either in tcl or jimtcl. I guess we should report it upstream and meanwhile bootstrap through jimtcl like you did initially
