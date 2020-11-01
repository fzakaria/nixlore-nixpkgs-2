From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julius: 1.4.1 -> 1.5.1
Date: Sun, 01 Nov 2020 17:27:58 +0000
Message-ID: <102263.c720123031@nixpkgs.nixlore.dev>
In-Reply-To: <102263@nixpkgs.nixlore.dev>
References: <102263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102263#issuecomment-720123031
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. Checking hydra, it looks like it's never built on darwin, so not a new issue, but according to upstream, macOs is supported, so we might as well fix it while we're here. The hydra failure on 1.4.1 is:
```
[  0%] Generating ../res/julius.icns
/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash: sips: command not found
make[2]: *** [CMakeFiles/julius.dir/build.make:82: ../res/julius.icns] Error 127
make[1]: *** [CMakeFiles/Makefile2:116: CMakeFiles/julius.dir/all] Error 2
make: *** [Makefile:160: all] Error 2
builder for '/nix/store/7wcyk8awnj2wrc5yvpn6q2zcppyaxlim-julius-1.4.1.drv' failed with exit code 2
```
@SuperSandro2000, do you have the full logs for the failed darwin build? Is it the same issue as before, `sips: command not found`? I assume we need to add whatever packages `sips` is part of to the `nativeBuildInputs` when building on darwin.
