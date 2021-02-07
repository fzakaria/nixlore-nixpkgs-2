From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graalvm-ce: 20.3.0 -> 21.0.0
Date: Sun, 07 Feb 2021 17:20:54 +0000
Message-ID: <112042.c774712582@nixpkgs.nixlore.dev>
In-Reply-To: <112042@nixpkgs.nixlore.dev>
References: <112042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112042#issuecomment-774712582
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `graalvm8-ce` and `graalvm11-ce` work on macOS.
>
> `babashka` is built successfully on macOS, though not tested.
>
> Building `clj-kondo` fails with the following error:
>
> ```
> Fatal error:com.oracle.svm.core.util.VMError$HostedError: Option name "HotSpotPostOnExceptions" has multiple definitions: org.graalvm.compiler.hotspot.meta.HotSpotExceptionDispatchPlugin$Options.HotSpotPostOnExceptions and org.graalvm.compiler.hotspot.meta.HotSpotNodePlugin$Options.HotSpotPostOnExceptions
>         at com.oracle.svm.core.util.VMError.shouldNotReachHere(VMError.java:68)
>         at com.oracle.svm.hosted.option.HostedOptionParser.collectOptions(HostedOptionParser.java:89)
>         at com.oracle.svm.hosted.option.HostedOptionParser.<init>(HostedOptionParser.java:62)
>         at com.oracle.svm.hosted.NativeImageGeneratorRunner.buildImage(NativeImageGeneratorRunner.java:258)
>         at com.oracle.svm.hosted.NativeImageGeneratorRunner.build(NativeImageGeneratorRunner.java:529)
>         at com.oracle.svm.hosted.NativeImageGeneratorRunner.main(NativeImageGeneratorRunner.java:119)
>         at com.oracle.svm.hosted.NativeImageGeneratorRunner$JDK9Plus.main(NativeImageGeneratorRunner.java:561)
> Error: Image build request failed with exit status 1
> com.oracle.svm.driver.NativeImage$NativeImageError: Image build request failed with exit status 1
>         at com.oracle.svm.driver.NativeImage.showError(NativeImage.java:1676)
>         at com.oracle.svm.driver.NativeImage.build(NativeImage.java:1426)
>         at com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:1387)
>         at com.oracle.svm.driver.NativeImage.main(NativeImage.java:1374)
>         at com.oracle.svm.driver.NativeImage$JDK9Plus.main(NativeImage.java:1858)
> ```
I think I will add a basic babashka test, so we can make sure it works.
