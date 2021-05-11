From: "yogsototh" <yogsototh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `clojure-lsp` issue with `fish` shell
Date: Tue, 11 May 2021 17:14:42 +0000
Message-ID: <122557.c838851058@nixpkgs.nixlore.dev>
In-Reply-To: <122557@nixpkgs.nixlore.dev>
References: <122557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122557#issuecomment-838851058
X-GitHub-Login: yogsototh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested with latest master commit
```
  unstable = import (fetchGit {
    name = "nixpkgsMaster";
    url = "https://github.com/NixOS/nixpkgs";
    ref = "refs/heads/master";
    rev = "bd538554801f61fb94ece45925e485c13775f9f4";
  }) {};
```
And if failed to build:
```
building '/nix/store/pi34js4bsh1r1cz2vq60slnl0ncp87p0-babashka-0.4.0.drv'...
patching sources
configuring
no configure script, doing nothing
building
Executing [
/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/bin/java \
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
-Dorg.graalvm.version=21.0.0 \
-Dorg.graalvm.config= \
-Dcom.oracle.graalvm.isaot=true \
-Djava.system.class.loader=com.oracle.svm.hosted.NativeImageSystemClassLoader \
-Xshare:off \
--module-path \
/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/truffle/truffle-api.jar \
-Djdk.internal.lambda.disableEagerInitialization=true \
-Djdk.internal.lambda.eagerlyInitialize=false \
-Djava.lang.invoke.InnerClassLambdaMetafactory.initializeLambdas=false \
-Dclojure.spec.skip-macros=true \
-Dclojure.compiler.direct-linking=true \
-Xmx4500m \
-javaagent:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/svm.jar \
-cp \
/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/llvm-wrapper-shadowed.jar:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/svm.jar:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/objectfile.jar:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/llvm-platform-specific-shadowed.jar:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/javacpp-shadowed.jar:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/svm-llvm.jar:/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/builder/pointsto.jar \
'com.oracle.svm.hosted.NativeImageGeneratorRunner$JDK9Plus' \
-imagecp \
/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/library-support.jar:/nix/store/290qlk281sfw74fjwcxclp2kz2ppmic5-babashka-0.4.0-standalone.jar \
-H:Path=/private/var/folders/gj/_7bxcvn974nd6_2139g84mdh0000gn/T/nix-build-babashka-0.4.0.drv-0 \
-H:Class=babashka.main \
-H:-CheckToolchain \
-H:+ReportExceptionStackTraces \
-H:IncludeResources=BABASHKA_VERSION \
-H:IncludeResources=SCI_VERSION \
-H:ClassInitialization=:build_time \
-H:Log=registerResource: \
-H:EnableURLProtocols=http,https,jar \
-H:+EnableAllSecurityServices \
-H:+JNI \
-H:FallbackThreshold=0 \
-H:+ReportUnsupportedElementsAtRuntime \
-H:ClassInitialization=org.postgresql.sspi.SSPIClient:run_time \
-H:+DumpTargetInfo \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.AudioFileReader \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.MidiFileReader \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.MixerProvider \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.FormatConversionProvider \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.sampled.spi.AudioFileWriter \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.MidiDeviceProvider \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.SoundbankReader \
-H:ServiceLoaderFeatureExcludeServices=javax.sound.midi.spi.MidiFileWriter \
-H:CLibraryPath=/nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/clibraries/darwin-amd64 \
-H:ReflectionConfigurationFiles=/nix/store/dzbh1sw6c9ajfm717hkkiax4dgjq5k9p-reflection.json \
-H:Name=bb \

]
[bb:71215]    classlist:   1,257.10 ms,  0.96 GB
[bb:71215]        (cap):   1,673.83 ms,  0.96 GB
The URL protocol jar is not tested and might not work as expected.
Supported URL protocols enabled by default: file,resource. Supported URL protocols available on demand: http,https.
[bb:71215]        setup:   2,573.80 ms,  0.96 GB
# Building image for target platform: org.graalvm.nativeimage.Platform$DARWIN_AMD64
# Using native toolchain:
#   Name: DarwinCCompilerInvoker (null)
#   Vendor: null
#   Version: 0.0.0
#   Target architecture: null
#   Path: /nix/store/47vpv5i10dwfg1cf5wca1k40f982g5fm-clang-wrapper-7.1.0/bin/cc
# Using CLibrary: com.oracle.svm.core.c.libc.NoLibC
[Use -Dgraal.LogFile=<path> to redirect Graal log output to a file.]
[thread:38] scope: ForkJoinPool-4-worker-19
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  ServiceLoaderFeature: registerResource: META-INF/services/java.nio.file.spi.FileSystemProvider
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  ServiceLoaderFeature: registerResource: META-INF/services/com.fasterxml.jackson.core.JsonFactory
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  ServiceLoaderFeature: registerResource: META-INF/services/jdk.internal.logger.DefaultLoggerFinder
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  ServiceLoaderFeature: registerResource: META-INF/services/javax.naming.spi.InitialContextFactory
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  Resources have been added by ServiceLoaderFeature. Automatic registration can be disabled with -H:-UseServiceLoaderFeature
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  ServiceLoaderFeature: registerResource: META-INF/services/java.net.ContentHandlerFactory
  [thread:38] scope: ForkJoinPool-4-worker-19.registerResource
  Resources have been added by ServiceLoaderFeature. Automatic registration can be disabled with -H:-UseServiceLoaderFeature
[bb:71215]     (clinit):     814.91 ms,  2.40 GB
# Static libraries:
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/clibraries/darwin-amd64/liblibchelper.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libnet.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/clibraries/darwin-amd64/libdarwin.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libextnet.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libnio.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libjava.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libfdlibm.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libsunec.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/static/darwin-amd64/libzip.a
#   ../../../../../../../nix/store/34q3nv9dhd57644jg1m3acmqmmd1m03w-graalvm11-ce-21.0.0/lib/svm/clibraries/darwin-amd64/libjvm.a
# Other libraries: stdc++,-framework CoreServices,-framework Foundation,pthread,dl,z
[bb:71215]   (typeflow):  14,141.67 ms,  2.40 GB
[bb:71215]    (objects):  17,847.70 ms,  2.40 GB
[bb:71215]   (features):   1,557.77 ms,  2.40 GB
[bb:71215]     analysis:  36,407.88 ms,  2.46 GB
Error: No instances of sun.security.provider.NativePRNG are allowed in the image heap as this class should be initialized at image runtime. To see how this object got instantiated use --trace-object-instantiation=sun.security.provider.NativePRNG.
Detailed message:
Trace: Object was reached by
        reading field java.security.SecureRandom.secureRandomSpi of
                constant java.security.SecureRandom@38e43cc2 reached by
        reading field sun.security.ssl.SSLContextImpl.secureRandom of
                constant sun.security.ssl.SSLContextImpl$TLSContext@57c02c46 reached by
        reading field javax.net.ssl.SSLContext.contextSpi of
                constant javax.net.ssl.SSLContext@79608e23 reached by
        scanning method org.httpkit.client.ClientSslEngineFactory.getContextInstance(ClientSslEngineFactory.java:29)
Call path from entry point to org.httpkit.client.ClientSslEngineFactory.getContextInstance():
        at org.httpkit.client.ClientSslEngineFactory.getContextInstance(ClientSslEngineFactory.java:29)
        at org.httpkit.client.ClientSslEngineFactory.trustAnybody(ClientSslEngineFactory.java:33)
        at org.httpkit.client$coerce_req.invokeStatic(client.clj:68)
        at org.httpkit.client$request.invokeStatic(client.clj:242)
        at org.httpkit.client$request.doInvoke(client.clj:180)
        at clojure.lang.RestFn.applyTo(RestFn.java:139)
        at babashka.main.main(Unknown Source)
        at com.oracle.svm.core.JavaMainWrapper.runCore(JavaMainWrapper.java:146)
        at com.oracle.svm.core.JavaMainWrapper.run(JavaMainWrapper.java:182)
        at com.oracle.svm.core.code.IsolateEnterStub.JavaMainWrapper_run_5087f5482cc9a6abc971913ece43acb471d2631b(generated:0)

com.oracle.svm.core.util.UserError$UserException: No instances of sun.security.provider.NativePRNG are allowed in the image heap as this class should be initialized at image runtime. To see how this object got instantiated use --trace-object-instantiation=sun.security.provider.NativePRNG.
Detailed message:
Trace: Object was reached by
        reading field java.security.SecureRandom.secureRandomSpi of
                constant java.security.SecureRandom@38e43cc2 reached by
        reading field sun.security.ssl.SSLContextImpl.secureRandom of
                constant sun.security.ssl.SSLContextImpl$TLSContext@57c02c46 reached by
        reading field javax.net.ssl.SSLContext.contextSpi of
                constant javax.net.ssl.SSLContext@79608e23 reached by
        scanning method org.httpkit.client.ClientSslEngineFactory.getContextInstance(ClientSslEngineFactory.java:29)
Call path from entry point to org.httpkit.client.ClientSslEngineFactory.getContextInstance():
        at org.httpkit.client.ClientSslEngineFactory.getContextInstance(ClientSslEngineFactory.java:29)
        at org.httpkit.client.ClientSslEngineFactory.trustAnybody(ClientSslEngineFactory.java:33)
        at org.httpkit.client$coerce_req.invokeStatic(client.clj:68)
        at org.httpkit.client$request.invokeStatic(client.clj:242)
        at org.httpkit.client$request.doInvoke(client.clj:180)
        at clojure.lang.RestFn.applyTo(RestFn.java:139)
        at babashka.main.main(Unknown Source)
        at com.oracle.svm.core.JavaMainWrapper.runCore(JavaMainWrapper.java:146)
        at com.oracle.svm.core.JavaMainWrapper.run(JavaMainWrapper.java:182)
        at com.oracle.svm.core.code.IsolateEnterStub.JavaMainWrapper_run_5087f5482cc9a6abc971913ece43acb471d2631b(generated:0)

        at com.oracle.svm.core.util.UserError.abort(UserError.java:82)
        at com.oracle.svm.hosted.FallbackFeature.reportAsFallback(FallbackFeature.java:233)
        at com.oracle.svm.hosted.NativeImageGenerator.runPointsToAnalysis(NativeImageGenerator.java:773)
        at com.oracle.svm.hosted.NativeImageGenerator.doRun(NativeImageGenerator.java:563)
        at com.oracle.svm.hosted.NativeImageGenerator.lambda$run$0(NativeImageGenerator.java:476)
        at java.base/java.util.concurrent.ForkJoinTask$AdaptedRunnableAction.exec(ForkJoinTask.java:1407)
        at java.base/java.util.concurrent.ForkJoinTask.doExec(ForkJoinTask.java:290)
        at java.base/java.util.concurrent.ForkJoinPool$WorkQueue.topLevelExec(ForkJoinPool.java:1020)
        at java.base/java.util.concurrent.ForkJoinPool.scan(ForkJoinPool.java:1656)
        at java.base/java.util.concurrent.ForkJoinPool.runWorker(ForkJoinPool.java:1594)
        at java.base/java.util.concurrent.ForkJoinWorkerThread.run(ForkJoinWorkerThread.java:183)
Caused by: com.oracle.graal.pointsto.constraints.UnsupportedFeatureException: No instances of sun.security.provider.NativePRNG are allowed in the image heap as this class should be initialized at image runtime. To see how this object got instantiated use --trace-object-instantiation=sun.security.provider.NativePRNG.
Detailed message:
Trace: Object was reached by
        reading field java.security.SecureRandom.secureRandomSpi of
                constant java.security.SecureRandom@38e43cc2 reached by
        reading field sun.security.ssl.SSLContextImpl.secureRandom of
                constant sun.security.ssl.SSLContextImpl$TLSContext@57c02c46 reached by
        reading field javax.net.ssl.SSLContext.contextSpi of
                constant javax.net.ssl.SSLContext@79608e23 reached by
        scanning method org.httpkit.client.ClientSslEngineFactory.getContextInstance(ClientSslEngineFactory.java:29)
Call path from entry point to org.httpkit.client.ClientSslEngineFactory.getContextInstance():
        at org.httpkit.client.ClientSslEngineFactory.getContextInstance(ClientSslEngineFactory.java:29)
        at org.httpkit.client.ClientSslEngineFactory.trustAnybody(ClientSslEngineFactory.java:33)
        at org.httpkit.client$coerce_req.invokeStatic(client.clj:68)
        at org.httpkit.client$request.invokeStatic(client.clj:242)
        at org.httpkit.client$request.doInvoke(client.clj:180)
        at clojure.lang.RestFn.applyTo(RestFn.java:139)
        at babashka.main.main(Unknown Source)
        at com.oracle.svm.core.JavaMainWrapper.runCore(JavaMainWrapper.java:146)
        at com.oracle.svm.core.JavaMainWrapper.run(JavaMainWrapper.java:182)
        at com.oracle.svm.core.code.IsolateEnterStub.JavaMainWrapper_run_5087f5482cc9a6abc971913ece43acb471d2631b(generated:0)

        at com.oracle.graal.pointsto.constraints.UnsupportedFeatures.report(UnsupportedFeatures.java:126)
        at com.oracle.svm.hosted.NativeImageGenerator.runPointsToAnalysis(NativeImageGenerator.java:770)
        ... 8 more
Error: Image build request failed with exit status 1
com.oracle.svm.driver.NativeImage$NativeImageError: Image build request failed with exit status 1
        at com.oracle.svm.driver.NativeImage.showError(NativeImage.java:1676)
        at com.oracle.svm.driver.NativeImage.build(NativeImage.java:1426)
        at com.oracle.svm.driver.NativeImage.performBuild(NativeImage.java:1387)
        at com.oracle.svm.driver.NativeImage.main(NativeImage.java:1374)
        at com.oracle.svm.driver.NativeImage$JDK9Plus.main(NativeImage.java:1858)
builder for '/nix/store/pi34js4bsh1r1cz2vq60slnl0ncp87p0-babashka-0.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/l0xir842g859a75ffhrlhhqhgyxa8awa-clojure-lsp-2021.04.13-12.47.33.drv': 1 dependencies couldn't be built
copying path '/nix/store/yxx91np0xhs9cn3jp9khv3q6q3pynxfj-ffmpeg-4.3.2-bin' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/0j5p0l1nz5h21j0v3a2dsj8k0m2winj4-home-manager-fonts.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rkckha4xnqb4jdmallqdfrxwvmjyy8k3-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dbxbbgksbchavrk05mab3m43ang774wv-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dbxbbgksbchavrk05mab3m43ang774wv-home-manager-generation.drv' failed
```
I think the main bug is probably fixed. This is just another one :).
This is late for me. I'll probably give it a look another day.

Thanks for checking!
