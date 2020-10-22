From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Thu, 22 Oct 2020 16:54:38 +0000
Message-ID: <100660.rc510315292@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc510158931@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc510158931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r510315292
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,351 @@
> [...]
> +
> +## Runnable JAR
> +
> +You are able to run `mvn compile` but how do you get a runnable artifact without having to use something like building an UberJar ?
> +
> +We will use the same repository we built above (either _double invocation_ or _buildMaven_) to setup a CLASSPATH for our JAR.
> +
> +### CLASSPATH

So fundamentally, your Java invocation needs to have **all** dependencies on the CLASSPATH.
> CLASSPATH is the search path Java uses to lookup classes

The CLASSPATH can be set explicitly within a JAR which the subsequent section does through the help of Maven via the plugin via the MANIFEST file.

Here is the contents of the JAR and we see the CLASSPATH is set and expected at a fixed location relative to the JAR.
```bash
❯ unzip -q -c /nix/store/8d4c3ibw8ynsn01ibhyqmc1zhzz75s26-maven-demo-1.0/share/java/maven-demo-1.0.jar
Manifest-Version: 1.0
Archiver-Version: Plexus Archiver
Built-By: nixbld
Class-Path: . ../../repository/com/vdurmont/emoji-java/5.1.1/emoji-jav
 a-5.1.1.jar ../../repository/org/json/json/20170516/json-20170516.jar
Created-By: Apache Maven 3.6.3
Build-Jdk: 1.8.0_265
Main-Class: Main
```

The first approach though instead builds the JAR normally and then augments the _makeWrapper_ to set the CLASSPATH via the command line.

You've given feedback on providing context on which is appropriate which I will do.

Fundamentally, if you are a _nixpkgs_ author wrapping another project, the method by setting the CLASSPATH via _makeWrapper_ is preferable since it's a bit more of a pain to create a patch file to change the project's pom.xml

If you are a project writer and using nix-shell or nix-build to build your project, it would be easier for you to modify your pom to add the required plugin.
