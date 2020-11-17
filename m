From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk11: package is huger than expected
Date: Tue, 17 Nov 2020 14:50:35 +0000
Message-ID: <104038.c728978518@nixpkgs.nixlore.dev>
In-Reply-To: <104038@nixpkgs.nixlore.dev>
References: <104038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104038#issuecomment-728978518
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am confused... Which openjdk are you pulling?

```
upstream_nix on  master λ nix-build -A openjdk11
/nix/store/rmk1s78arwlmwc2vc9j493kkrzxjp121-openjdk-11.0.9+11

upstream_nix on  master λ find ./result/ -name 'libjvm.so' -exec ls -lah {} \;
-r--r--r-- 1 tsteinbach tsteinbach 21M Dec 31  1969 ./result/lib/openjdk/lib/server/libjvm.so
```

All of these may be interesting flags for our builds: (from https://ci.adoptopenjdk.net/job/build-scripts/job/jobs/job/jdk11u/job/jdk11u-linux-x64-hotspot/803/consoleText)

```
--with-jvm-features=shenandoahgc
--with-debug-level=release
--with-native-debug-symbols=none
--with-jvm-variants=server
--disable-warnings-as-errors
--enable-ccache
--enable-dtrace=auto
```
