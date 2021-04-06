From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: build it from source
Date: Tue, 06 Apr 2021 18:18:37 +0000
Message-ID: <116758.c814337440@nixpkgs.nixlore.dev>
In-Reply-To: <116758@nixpkgs.nixlore.dev>
References: <116758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116758#issuecomment-814337440
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried it again on my machine.Takes a few minutes but succeeds.
I've pasted a snippet of it working showing that it's downloading all the dependencies properly from Maven.

```
❯ nix-build --no-out-link -A jruby
these derivations will be built:
  /nix/store/48qykn1w4d0ag765zw3zgghfci6j3f8w-source.drv
  /nix/store/77gwisx30wyw09liljqy1sappwx50n0a-jruby-maven-repository.drv
  /nix/store/49q9194y69546gzdw04qllfnqnbfpfr3-jruby-9.2.16.0.drv
these paths will be fetched (22.15 MiB download, 68.27 MiB unpacked):
  /nix/store/1arvgqvsnyp6xsgrhmzl6qjb427xr2w9-libkrb5-1.18-dev
  /nix/store/3mx947xcmsyk79izqc8ifv31qafp80pc-gnugrep-3.6
..
....
.......
npacking source archive /build/9.2.16.0.tar.gz
building '/nix/store/77gwisx30wyw09liljqy1sappwx50n0a-jruby-maven-repository.drv'...
unpacking sources
unpacking source archive /nix/store/qgafiw5m1h20h69x2zfwjzsi3abcgm9y-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
Downloading from central: https://repo.maven.apache.org/maven2/io/takari/polyglot/polyglot-ruby/0.3.1.1/polyglot-ruby-0.3.1.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/io/takari/polyglot/polyglot-ruby/0.3.1.1/polyglot-ruby-0.3.1.1.pom (5.4 kB at 13 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/io/takari/polyglot/polyglot/0.3.1/polyglot-0.3.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/io/takari/polyglot/polyglot/0.3.1/polyglot-0.3.1.pom (7.5 kB at 45 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/io/takari/takari/27/takari-27.pom
Downloaded from central: https://repo.maven.apache.org/maven2/io/takari/takari/27/takari-27.pom (14 kB at 352 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven/3.5.0/maven-3.5.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven/3.5.0/maven-3.5.0.pom (25 kB at 708 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-parent/27/maven-parent-27.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/maven/maven-parent/27/maven-parent-27.pom (41 kB at 1.0 MB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/apache/17/apache-17.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/apache/17/apache-17.pom (16 kB at 554 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/io/takari/polyglot/polyglot-common/0.3.1/polyglot-common-0.3.1.pom
Downloaded from central: https://repo.maven.apache.org/maven2/io/takari/polyglot/polyglot-common/0.3.1/polyglot-common-0.3.1.pom (1.2 kB at 8.1 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/org/jruby/jruby/9.1.17.0/jruby-9.1.17.0.pom
Downloaded from central: https://repo.maven.apache.org/maven2/org/jruby/jruby/9.1.17.0/jruby-9.1.17.0.pom (6.9 kB at 69 kB/s)
..
.....
........
Downloaded from central: https://repo.maven.apache.org/maven2/org/codehaus/plexus/plexus-classworlds/2.2.2/plexus-classworlds-2.2.2.jar (46 kB at 165 kB/s)
Downloading from central: https://repo.maven.apache.org/maven2/junit/junit/3.8.2/junit-3.8.2.jar
Downloaded from central: https://repo.maven.apache.org/maven2/org/apache/xbean/xbean-reflect/3.4/xbean-reflect-3.4.jar (134 kB at 446 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/junit/junit/3.8.2/junit-3.8.2.jar (121 kB at 360 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/commons-logging/commons-logging-api/1.1/commons-logging-api-1.1.jar (45 kB at 133 kB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/log4j/log4j/1.2.12/log4j-1.2.12.jar (358 kB at 1.0 MB/s)
Downloaded from central: https://repo.maven.apache.org/maven2/com/google/collections/google-collections/1.0/google-collections-1.0.jar (640 kB at 1.7 MB/s)
[INFO] Compiling 7 source files to /build/source/core/target/classes
[INFO] 
[INFO] --- maven-resources-plugin:2.6:copy-resources (default) @ jruby-core ---
[INFO] Using 'utf-8' encoding to copy filtered resources.
[INFO] Copying 1 resource to /build/source/core/src/main/java
[INFO] Copying 4 resources to /build/source/core/src/main/java/META-INF/
[INFO] 
[INFO] --- maven-compiler-plugin:3.3:compile (default-compile) @ jruby-core ---
[INFO] Compiling 1429 source files to /build/source/core/target/classes
...
....
/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/jrubyc: interpreter directive changed from "#!/usr/bin/env jruby" to "/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/jruby"
/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/jirb: interpreter directive changed from "#!/usr/bin/env jruby" to "/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/jruby"
/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/gem: interpreter directive changed from "#!/usr/bin/env jruby" to "/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/jruby"
/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/ri: interpreter directive changed from "#!/usr/bin/env jruby" to "/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0/bin/jruby"
/nix/store/47k8m4j7a3rz3xd0icbmrrr8f6bl5aik-jruby-9.2.16.0
```
