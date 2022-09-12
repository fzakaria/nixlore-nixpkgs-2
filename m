From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Mon, 12 Sep 2022 21:56:49 +0000
Message-ID: <189546.c1244558552@nixpkgs.nixlore.dev>
In-Reply-To: <189546@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#issuecomment-1244558552
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had any luck with it yet, but with the `jar` cli it's possible to extract & update jars:
https://docs.oracle.com/javase/tutorial/deployment/jar/unpack.html
https://docs.oracle.com/javase/tutorial/deployment/jar/update.html

This is what I tried:
```nix
  patchPhase = ''
    runHook prePatch
    mkdir -p tmp
    ${openjdk17}/bin/jar xvf jar/lanterna.jar com/googlecode/lanterna/terminal/ansi/UnixLikeTTYTerminal.class
    sed -i "s|/bin/stty|${coreutils}/bin/stty|g" com/googlecode/lanterna/terminal/ansi/UnixLikeTTYTerminal.class
    ${openjdk17}/bin/jar uvf jar/lanterna.jar com/googlecode/lanterna/terminal/ansi/UnixLikeTTYTerminal.class
    rm -f com/googlecode/lanterna/terminal/ansi/UnixLikeTTYTerminal.class
    runHook postPatch
  '';
```

And it currently fails with the following error on the `jar uvf` command:
```
java.lang.IllegalArgumentException: malformed input off : 1, length : 1
        at java.base/java.lang.String.throwMalformed(String.java:1240)
        at java.base/java.lang.String.decodeUTF8_UTF16(String.java:1191)
        at java.base/java.lang.String.newStringUTF8NoRepl(String.java:728)
        at java.base/java.lang.System$2.newStringUTF8NoRepl(System.java:2398)
        at java.base/java.util.zip.ZipCoder$UTF8ZipCoder.toString(ZipCoder.java:199)
        at java.base/java.util.zip.ZipCoder.toStringUTF8(ZipCoder.java:90)
        at java.base/java.util.zip.ZipInputStream.readLOC(ZipInputStream.java:301)
        at java.base/java.util.zip.ZipInputStream.getNextEntry(ZipInputStream.java:124)
        at jdk.jartool/sun.tools.jar.Main.update(Main.java:934)
        at jdk.jartool/sun.tools.jar.Main.run(Main.java:347)
        at jdk.jartool/sun.tools.jar.Main.main(Main.java:1683)
Caused by: java.nio.charset.MalformedInputException: Input length = 1
        ... 11 more
```
