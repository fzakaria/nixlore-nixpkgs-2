From: "ksonj" <ksonj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [coursier] Provided Java environment is not being picked up
Date: Fri, 27 Nov 2020 09:34:10 +0000
Message-ID: <105126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105126
X-GitHub-Login: ksonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When running coursier in an environment that provides a JRE the Java environment is not being picked up

**To Reproduce**
Steps to reproduce the behavior:
1. Either build nix docker image:

Dockerfile
```
FROM nixos/nix

RUN nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs
RUN nix-channel --update

RUN nix-env -iA nixpkgs.openjdk8
RUN nix-env -iA nixpkgs.coursier
```
with
```
docker build . -t repro
```
OR

install coursier and openjdk8 via nix-shell or nix-env

2.  Then run coursier: `coursier java --version` (or `docker run repro coursier java --version`)

**Expected behavior**
This displays
```
openjdk 14.0.2-internal 2020-07-14
OpenJDK Runtime Environment (build 14.0.2-internal+0-adhoc..jdk14u-jdk-14.0.2-ga)
OpenJDK 64-Bit Server VM (build 14.0.2-internal+0-adhoc..jdk14u-jdk-14.0.2-ga, mixed mode, sharing)
```
while I would expect this to show Java 8 being used.

**Additional context**

In the default.nix for coursier the [JRE-path is prepended to PATH in the call to wrapProgram](https://github.com/NixOS/nixpkgs/blob/15eb465cd949d50ea6fa69cc5114c340af1f27c9/pkgs/development/tools/coursier/default.nix#L30)

I am trying to debug the following problem when I run ammonite via coursier:
```
$ coursier launch com.lihaoyi:ammonite_2.13.3:2.3.8 -M ammonite.Main

Loading...
Welcome to the Ammonite Repl 2.3.8 (Scala 2.13.3 Java 14.0.2-internal)
@ ()  // Any expression and even just a newline will trigger this 
scala.reflect.internal.MissingRequirementError: object java.lang.Object in compiler mirror not found.
  scala.reflect.internal.MissingRequirementError$.notFound(MissingRequirementError.scala:24)
  scala.reflect.internal.Mirrors$RootsBase.$anonfun$getModuleOrClass$6(Mirrors.scala:66)
  scala.reflect.internal.Mirrors$RootsBase.getModuleOrClass(Mirrors.scala:66)
  scala.reflect.internal.Mirrors$RootsBase.getModuleOrClass(Mirrors.scala:56)
  scala.reflect.internal.Mirrors$RootsBase.getRequiredClass(Mirrors.scala:56)
  scala.reflect.internal.Definitions$DefinitionsClass.ObjectClass$lzycompute(Definitions.scala:287)
  scala.reflect.internal.Definitions$DefinitionsClass.ObjectClass(Definitions.scala:287)
  scala.reflect.internal.Definitions$DefinitionsClass.init(Definitions.scala:1608)
  scala.tools.nsc.Global$Run.<init>(Global.scala:1214)
  ammonite.interp.Compiler$$anon$1.<init>(Compiler.scala:274)
  ammonite.interp.Compiler$.apply(Compiler.scala:142)
  ammonite.interp.CompilerLifecycleManager.init(CompilerLifecycleManager.scala:89)
  ammonite.interp.CompilerLifecycleManager.preprocess(CompilerLifecycleManager.scala:57)
  ammonite.interp.Interpreter.$anonfun$processLine$4(Interpreter.scala:251)
  ammonite.util.Res$Success.flatMap(Res.scala:62)
  ammonite.interp.Interpreter.$anonfun$processLine$2(Interpreter.scala:244)
  ammonite.util.Catching.flatMap(Res.scala:115)
  ammonite.interp.Interpreter.processLine(Interpreter.scala:243)
  ammonite.repl.Repl.$anonfun$action$8(Repl.scala:197)
  ammonite.util.Res$Success.flatMap(Res.scala:62)
  ammonite.repl.Repl.$anonfun$action$4(Repl.scala:184)
  ammonite.repl.Scoped.$anonfun$flatMap$1(Signaller.scala:45)
  ammonite.repl.Signaller.apply(Signaller.scala:28)
  ammonite.repl.Scoped.flatMap(Signaller.scala:45)
  ammonite.repl.Scoped.flatMap$(Signaller.scala:45)
  ammonite.repl.Signaller.flatMap(Signaller.scala:16)
  ammonite.repl.Repl.$anonfun$action$2(Repl.scala:176)
  ammonite.util.Catching.flatMap(Res.scala:115)
  ammonite.repl.Repl.action(Repl.scala:168)
  ammonite.repl.Repl.loop$1(Repl.scala:208)
  ammonite.repl.Repl.run(Repl.scala:223)
  ammonite.Main.$anonfun$run$1(Main.scala:223)
  scala.Option.getOrElse(Option.scala:201)
  ammonite.Main.run(Main.scala:211)
  ammonite.MainRunner.$anonfun$runRepl$1(Main.scala:415)
  ammonite.MainRunner.watchLoop(Main.scala:396)
  ammonite.MainRunner.runRepl(Main.scala:415)
  ammonite.Main$.main0(Main.scala:321)
  ammonite.Main$.main(Main.scala:270)
  ammonite.Main.main(Main.scala)
  jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
  jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
  jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
  java.lang.reflect.Method.invoke(Method.java:564)
  coursier.cli.launch.Launch$.$anonfun$launch$6(Launch.scala:180)
  coursier.cli.launch.Launch$.$anonfun$launchCall$13(Launch.scala:354)
  coursier.cli.launch.Launch$.run(Launch.scala:540)
  coursier.cli.Coursier$.$anonfun$runA$2(Coursier.scala:157)
  coursier.cli.Coursier$.$anonfun$runA$2$adapted(Coursier.scala:139)
  coursier.cli.CommandAppPreA.run(CommandAppPreA.scala:22)
  caseapp.core.app.CommandAppWithPreCommand.$anonfun$main$5(CommandAppWithPreCommand.scala:99)
  caseapp.core.app.CommandAppWithPreCommand.$anonfun$main$5$adapted(CommandAppWithPreCommand.scala:99)
  scala.util.Either.fold(Either.scala:191)
  caseapp.core.app.CommandAppWithPreCommand.$anonfun$main$3(CommandAppWithPreCommand.scala:99)
  caseapp.core.app.CommandAppWithPreCommand.$anonfun$main$3$adapted(CommandAppWithPreCommand.scala:85)
  scala.Option.foreach(Option.scala:407)
  caseapp.core.app.CommandAppWithPreCommand.main(CommandAppWithPreCommand.scala:85)
  coursier.cli.Coursier$.main(Coursier.scala:104)
  coursier.cli.Coursier.main(Coursier.scala)
  jdk.internal.reflect.NativeMethodAccessorImpl.invoke0(Native Method)
  jdk.internal.reflect.NativeMethodAccessorImpl.invoke(NativeMethodAccessorImpl.java:62)
  jdk.internal.reflect.DelegatingMethodAccessorImpl.invoke(DelegatingMethodAccessorImpl.java:43)
  java.lang.reflect.Method.invoke(Method.java:564)
  coursier.bootstrap.launcher.a.a(Unknown Source)
  coursier.bootstrap.launcher.Launcher.main(Unknown Source)


@  
```
This happens on NixOS for me, but is also reproducible via the following Docker-Image:
```
FROM nixos/nix

RUN nix-channel --add https://nixos.org/channels/nixpkgs-unstable nixpkgs
RUN nix-channel --update

RUN nix-env -iA nixpkgs.ncurses
RUN nix-env -iA nixpkgs.coursier
```
with
```
docker build . -t repro
docker run -it repro coursier launch com.lihaoyi:ammonite_2.13.3:2.3.8 -M ammonite.Main
```
This does not happen with Java 8, which can be shown by running the unwrapped coursier in an environment where Java 8 is available, which again is why I'd propose to change the call to `wrapProgram` from
```
wrapProgram $out/bin/coursier --prefix PATH ":" ${jre}/bin
```
to
```
wrapProgram $out/bin/coursier --suffix PATH ":" ${jre}/bin
```
so people can bring their on JRE to work around this issue.

**Notify maintainers**
@orivej @NeQuissimus @JesusMtnez @adelbertc

**Metadata**

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 21.03pre253635.2247d824fe0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(kalle): `"nixos1909-19.09.2520.289466dd6a1, nixos2003-20.03.3021.5659cb448e9"`
 - channels(root): `"nixos-21.03pre253635.2247d824fe0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - coursier
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105126
