From: "wnklmnn" <wnklmnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jugglinglab: 1.2.1 -> 1.4.1 [WIP]
Date: Tue, 27 Apr 2021 18:12:49 +0000
Message-ID: <120757.c827810319@nixpkgs.nixlore.dev>
In-Reply-To: <120757@nixpkgs.nixlore.dev>
References: <120757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120757#issuecomment-827810319
X-GitHub-Login: wnklmnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, it turns out that the new version uses OR-tools, which seems to be unavailable for Java in NixOS. I guess we need to package OR-tools first...

I've noticed that on aswell. I also naively tried adding 'jkd' and 'maven' to the dependencies of or-tools and adding 'package_java'  as a build target. Sadly I does not seem to be that easy :(

nix-build or-tools with jdk and maven
```
[INFO] Scanning for projects...
[INFO]
[INFO] --------------< com.google.ortools:ortools-linux-x86-64 >---------------
[INFO] Building com.google.ortools:ortools-linux-x86-64 8.1.9999
[INFO] --------------------------------[ jar ]---------------------------------
Downloading from central: https://repo.maven.apache.org/maven2/org/apache/maven/plugins/maven-source-plugin/3.2.0/maven-source-plugin-3.2.0.pom
[INFO] ------------------------------------------------------------------------
[INFO] BUILD FAILURE
[INFO] ------------------------------------------------------------------------
[INFO] Total time:  0.247 s
[INFO] Finished at: 2021-04-27T14:29:53Z
[INFO] ------------------------------------------------------------------------
[ERROR] Plugin org.apache.maven.plugins:maven-source-plugin:3.2.0 or one of its dependencies could not be resolved: Failed to read artifact descriptor for org.apache.maven.plugins:maven-source-plugin:jar:3.2.0: Could not transfer artifact org.apache.maven.plugins:maven-source-plugin:pom:3.2.0 from/to central (https://repo.maven.apache.org/maven2): Transfer failed for https://repo.maven.apache.org/maven2/org/apache/maven/plugins/maven-source-plugin/3.2.0/maven-source-plugin-3.2.0.pom: Unknown host repo.maven.apache.org: Name or service not known -> [Help 1]
[ERROR]
[ERROR] To see the full stack trace of the errors, re-run Maven with the -e switch.
[ERROR] Re-run Maven using the -X switch to enable full debug logging.
[ERROR]
[ERROR] For more information about the errors and possible solutions, please read the following articles:
[ERROR] [Help 1] http://cwiki.apache.org/confluence/display/MAVEN/PluginResolutionException
make: *** [makefiles/Makefile.java.mk:401: temp_java/ortools-linux-x86-64/timestamp] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/bv0y4zdk9yjy4kwjzndan6wma85lh70a-or-tools-8.1.drv' failed with exit code 2
error: build of '/nix/store/bv0y4zdk9yjy4kwjzndan6wma85lh70a-or-tools-8.1.drv' failed
```
