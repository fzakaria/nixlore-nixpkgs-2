From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdc++.so.6 from GCC requires GLIBC_2.33 but gets linked with glibc-2.32
Date: Wed, 22 Sep 2021 12:17:23 +0000
Message-ID: <138821.c924875030@nixpkgs.nixlore.dev>
In-Reply-To: <138821@nixpkgs.nixlore.dev>
References: <138821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138821#issuecomment-924875030
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce the problem directly in the shell:

```
~ on ☁️  (eu-west-1) took 1m47s
❯ export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib/lib/

~ on ☁️  (eu-west-1)
❯ export _JAVA_OPTIONS="-Djava.library.path=`pwd`"

~ on ☁️  (eu-west-1)
❯ jshell
Picked up _JAVA_OPTIONS: -Djava.library.path=/home/pavel
|  Welcome to JShell -- Version 11.0.12
|  For an introduction type: /help intro

jshell> System.loadLibrary("rocksdbjni-linux64");

jshell>
```

But a project under IDEA, doing exactly the same thing, fails. Possibly the issue is not related to IDEA itself but something is wrong with graalvm formula.

I'll make a repro.
