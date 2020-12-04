From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Fri, 04 Dec 2020 07:49:38 +0000
Message-ID: <105815.c738625755@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-738625755
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the babashka build, but clj-kondo still fails:
```
these derivations will be built:
  /nix/store/lwp8315zhvqwi7m0dwwg3vpk998ivnv8-clj-kondo-2020.11.07.drv
building '/nix/store/lwp8315zhvqwi7m0dwwg3vpk998ivnv8-clj-kondo-2020.11.07.drv'...
patching sources
configuring
no configure script, doing nothing
building
Executing [
/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/bin/java \
-XX:+UseParallelGC \
-XX:+UnlockExperimentalVMOptions \
-XX:+EnableJVMCI \
-Dtruffle.TrustAllTruffleRuntimeProviders=true \
-Dtruffle.TruffleRuntime=com.oracle.truffle.api.impl.DefaultTruffleRuntime \
-Dgraalvm.ForcePolyglotInvalid=true \
-Dgraalvm.locatorDisabled=true \
-Dsubstratevm.IgnoreGraalVersionCheck=true \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.aarch64=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.amd64=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.code.site=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.code.stack=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.code=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.common=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.hotspot.aarch64=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.hotspot.amd64=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.hotspot.sparc=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.hotspot=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.meta=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.runtime=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.services=ALL-UNNAMED \
--add-exports=jdk.internal.vm.ci/jdk.vm.ci.sparc=ALL-UNNAMED \
--add-exports=org.graalvm.truffle/com.oracle.truffle.api=ALL-UNNAMED \
--add-opens=jdk.internal.vm.compiler/org.graalvm.compiler.debug=ALL-UNNAMED \
--add-opens=jdk.internal.vm.compiler/org.graalvm.compiler.nodes=ALL-UNNAMED \
--add-opens=jdk.unsupported/sun.reflect=ALL-UNNAMED \
--add-opens=java.base/jdk.internal.module=ALL-UNNAMED \
--add-opens=java.base/jdk.internal.ref=ALL-UNNAMED \
--add-opens=java.base/jdk.internal.reflect=ALL-UNNAMED \
--add-opens=java.base/java.io=ALL-UNNAMED \
--add-opens=java.base/java.lang=ALL-UNNAMED \
--add-opens=java.base/java.lang.reflect=ALL-UNNAMED \
--add-opens=java.base/java.lang.invoke=ALL-UNNAMED \
--add-opens=java.base/java.lang.ref=ALL-UNNAMED \
--add-opens=java.base/java.net=ALL-UNNAMED \
--add-opens=java.base/java.nio=ALL-UNNAMED \
--add-opens=java.base/java.nio.file=ALL-UNNAMED \
--add-opens=java.base/java.security=ALL-UNNAMED \
--add-opens=java.base/javax.crypto=ALL-UNNAMED \
--add-opens=java.base/java.util=ALL-UNNAMED \
--add-opens=java.base/java.util.concurrent.atomic=ALL-UNNAMED \
--add-opens=java.base/sun.security.x509=ALL-UNNAMED \
--add-opens=java.base/jdk.internal.logger=ALL-UNNAMED \
--add-opens=java.desktop/sun.java2d.cmm.profiles=ALL-UNNAMED \
--add-opens=org.graalvm.sdk/org.graalvm.nativeimage.impl=ALL-UNNAMED \
--add-opens=org.graalvm.sdk/org.graalvm.polyglot=ALL-UNNAMED \
--add-opens=org.graalvm.truffle/com.oracle.truffle.polyglot=ALL-UNNAMED \
--add-opens=org.graalvm.truffle/com.oracle.truffle.api.impl=ALL-UNNAMED \
-XX:+UseJVMCINativeLibrary \
-Xss10m \
-Xms1g \
-Xmx14g \
-Duser.country=US \
-Duser.language=en \
-Djava.awt.headless=true \
-Dorg.graalvm.version=20.3.0 \
-Dorg.graalvm.config= \
-Dcom.oracle.graalvm.isaot=true \
-Djava.system.class.loader=com.oracle.svm.hosted.NativeImageSystemClassLoader \
-Xshare:off \
--module-path \
/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/truffle/truffle-api.jar \
-Djdk.internal.lambda.disableEagerInitialization=true \
-Djdk.internal.lambda.eagerlyInitialize=false \
-Djava.lang.invoke.InnerClassLambdaMetafactory.initializeLambdas=false \
-Dclojure.spec.skip-macros=true \
-Dclojure.compiler.direct-linking=true \
-Xmx3g \
-javaagent:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/svm.jar \
-cp \
/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/llvm-platform-specific-shadowed.jar:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/svm-llvm.jar:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/llvm-wrapper-shadowed.jar:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/pointsto.jar:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/objectfile.jar:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/javacpp-shadowed.jar:/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/builder/svm.jar \
'com.oracle.svm.hosted.NativeImageGeneratorRunner$JDK9Plus' \
-watchpid \
4 \
-imagecp \
/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/library-support.jar:/nix/store/hzg60jrz9n277b1d9wz6jihh5fmf605y-clj-kondo-2020.11.07-standalone.jar \
-H:Path=/build \
-H:Class=clj_kondo.main \
-H:ClassInitialization=org.graalvm.polyglot:build_time \
-H:Features=org.graalvm.home.HomeFinderFeature \
-H:+ReportExceptionStackTraces \
'-H:IncludeResources=clj_kondo/impl/cache/built_in/.*' \
-H:ClassInitialization=:build_time \
-H:Log=registerResource: \
-H:FallbackThreshold=0 \
-H:CLibraryPath=/nix/store/k7z4k4az6jrrg7zn3mlk3w4zxlpyfmca-graalvm11-ce-20.3.0/lib/svm/clibraries/linux-amd64 \
-H:ReflectionConfigurationFiles=/nix/store/2853gvf93rlwwkzp8libm2xbs43a5vab-reflection.json \
-H:Name=clj-kondo \

]
Fatal error:com.oracle.svm.core.util.VMError$HostedError: Option name "TruffleMultiThreaded" has multiple definitions: com.oracle.svm.truffle.api.SubstrateTruffleOptions.TruffleMultiThreaded and com.oracle.svm.truffle.api.SubstateTruffleOptions.TruffleMultiThreaded
        at com.oracle.svm.core.util.VMError.shouldNotReachHere(VMError.java:68)
        at com.oracle.svm.hosted.option.HostedOptionParser.collectOptions(HostedOptionParser.java:89)
        at com.oracle.svm.hosted.option.HostedOptionParser.<init>(HostedOptionParser.java:62)
        at com.oracle.svm.hosted.NativeImageGeneratorRunner.buildImage(NativeImageGeneratorRunner.java:238)
        at com.oracle.svm.hosted.NativeImageGeneratorRunner.build(NativeImageGeneratorRunner.java:509)
        at com.oracle.svm.hosted.NativeImageGeneratorRunner.main(NativeImageGeneratorRunner.java:115)
        at com.oracle.svm.hosted.NativeImageGeneratorRunner$JDK9Plus.main(NativeImageGeneratorRunner.java:541)
Error: Image build request failed with exit status 1
com.oracle.svm.driver.NativeImage$NativeImageError: Image build request failed with exit status 1
        at com.oracle.svm.driver.NativeImage.showError(NativeImage.java:1647)
        at com.oracle.svm.driver.NativeImage.build(NativeImage.java:1397)
        at com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:1358)
        at com.oracle.svm.driver.NativeImage.main(NativeImage.java:1317)
        at com.oracle.svm.driver.NativeImage$JDK9Plus.main(NativeImage.java:1829)
builder for '/nix/store/lwp8315zhvqwi7m0dwwg3vpk998ivnv8-clj-kondo-2020.11.07.drv' failed with exit code 1
error: build of '/nix/store/lwp8315zhvqwi7m0dwwg3vpk998ivnv8-clj-kondo-2020.11.07.drv' failed
```
/cc @borkdude
