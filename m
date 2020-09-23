From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: add derivation to generate bespoke minimal JRE's
Date: Wed, 23 Sep 2020 16:22:03 +0000
Message-ID: <98383.c697634578@nixpkgs.nixlore.dev>
In-Reply-To: <98383@nixpkgs.nixlore.dev>
References: <98383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98383#issuecomment-697634578
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > how to discover (given a jar file?) what modules does a package need.
> 
> I'm not quite sure myself smile

Requirements are declared per-module and one JAR file might contain multiple modules. A pragmatic choice would thus be to take the union of the requirements of all modules inside the JAR file.

This leads to the question of how requirements for a module can be discovered. The requirements are part of the module declaration as specified in [Section 7.7.1 of the Java Language Specification (I am linking the specs of Java 11 here, since that's the current LTS)](https://docs.oracle.com/javase/specs/jls/se11/html/jls-7.html#jls-7.7.1). Maybe also [this blog post by Baeldung](https://www.baeldung.com/java-9-modularity#1-requires) helps.

So, a very rough sketch:
1. Extract all `${MODULE_NAME}/module-info.class` files from the JAR.
2. Parse the files from (1.) and decode their dependencies.

On my machine, I can use `jar` to do that:

```
$ jar --describe-module --file=/home/lorenz/.gradle/caches/modules-2/files-2.1/org.opentest4j/opentest4j/1.2.0/28c11eb91f9b6d8e200631d46e20a7f407f2a046/opentest4j-1.2.0.jar
org.opentest4j@1.2.0 jar:file:///home/lorenz/.gradle/caches/modules-2/files-2.1/org.opentest4j/opentest4j/1.2.0/28c11eb91f9b6d8e200631d46e20a7f407f2a046/opentest4j-1.2.0.jar/!module-info.class
exports org.opentest4j
requires java.base mandated
```

```
$ jar --describe-module --file /home/lorenz/.gradle/caches/modules-2/files-2.1/org.glassfish/javax.json/1.0.4/3178f73569fd7a1e5ffc464e680f7a8cc784b85a/javax.json-1.0.4.jar
No module descriptor found. Derived automatic module.

javax.json@1.0.4 automatic
requires java.base mandated
contains javax.json
contains javax.json.spi
contains javax.json.stream
contains org.glassfish.json
contains org.glassfish.json.api
```
