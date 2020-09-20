From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add jdk11 jre and headless jre
Date: Sun, 20 Sep 2020 08:39:19 +0000
Message-ID: <98275.r492180301@nixpkgs.nixlore.dev>
In-Reply-To: <98275@nixpkgs.nixlore.dev>
References: <98275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98275#pullrequestreview-492180301
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that we gain anything by having a separate jre.  The only reason to have it is to reduce disk space, right?  With openjdk8, this worked because the jdk had a symlink to the jre and they shared the common parts.  The jdk only contained ~90M of extra files.

However with openjdk11, these would all be duplicated:
```
$ nix path-info -shf. openjdk11{,_headless}{,_jre}
/nix/store/0lk952m5wd3mfxrky83fjvcabzl5p56m-openjdk-headless-11.0.8+10           533.1M
/nix/store/9rrfn0ym3k0viq320zym034cr9zwfz8n-openjdk-11.0.8+10-jre                327.2M
/nix/store/ly9hzlych5qsnnd6y65bzl1a4b64acvl-openjdk-headless-11.0.8+10-jre       325.8M
/nix/store/p2pl3kcd8zdc1d62yslgh8k02b9n6am2-openjdk-11.0.8+10                    691.2M
```
The jre derivations cost an extra 650 megabytes.

In case anybody wonders why openjdk11 is almost 10x larger than openjdk8, you're not alone.  By far the largest part is `java.base.jmod`, which is of course required.  These are the ten largest files:
```
245M    result/lib/openjdk/jmods/java.base.jmod
153M    result/lib/openjdk/lib/modules
87M     result/lib/openjdk/lib/libjfxwebkit.so
62M     result/lib/openjdk/lib/src.zip
31M     result/lib/openjdk/jmods/javafx.web.jmod
22M     result/lib/openjdk/jmods/java.desktop.jmod
21M     result/lib/openjdk/lib/server/libjvm.so
9.2M    result/lib/openjdk/jmods/jdk.localedata.jmod
6.4M    result/lib/openjdk/jmods/jdk.compiler.jmod
5.9M    result/lib/openjdk/jmods/jdk.internal.vm.compiler.jmod
```
