From: "bjpbakker" <bjpbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: fix JAVA_HOME
Date: Sun, 06 Dec 2020 19:46:16 +0000
Message-ID: <106065.c739553229@nixpkgs.nixlore.dev>
In-Reply-To: <106065@nixpkgs.nixlore.dev>
References: <106065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106065#issuecomment-739553229
X-GitHub-Login: bjpbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation for this? Was there a problem without this patch?

When launching Minecraft through the `minecraft-launcher` it to run java. This patch fixes the value of `JAVA_HOME` set in the wrapper, so that `minecraft-launcher` can use the appropriate JRE.

```
Unable to locate the Java runtime.
Error details: Success
Filename on disk: java
Path: /nix/store/gn29h5q4jkwqh634r2aw38vj2hcs17xw-openjdk-14.0.2-ga/lib/openjdk/bin/bin/java
Exists: Nonexistent
```

> Actually it seems that I can run minecraft without the `JAVA_HOME` line at all, so we should probably remove it.

When I removed the `JAVA_HOME` line from the wrapper completely, `minecraft-launcher` seems to try and use `/usr/bin/java` which also doesn't exist.

```
Unable to locate the Java runtime.
Error details: Success
Filename on disk: java
Path: /usr/bin/java
Exists: Nonexistent
```

With no java installed globally on my system, the `JAVA_HOME` env in the wrapper is necessary for `minecraft-launcher` to detect which JRE to use.
