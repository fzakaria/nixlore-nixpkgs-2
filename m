From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Runelite cannot enable GPU plugin (AMD hardware?)
Date: Sat, 22 May 2021 12:23:00 +0000
Message-ID: <123827.c846400787@nixpkgs.nixlore.dev>
In-Reply-To: <123827@nixpkgs.nixlore.dev>
References: <123827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123827#issuecomment-846400787
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More information (not sure if its a hardware thing or a general thing): It seems that the launcher for runelite downloads these 'missing' libraries into `.runelite` as shown below. I wonder if this issue with the GPU is because of some NixOS-specific issues with runelite being installed and not having access. 

I believe setting the following fixed the missing `libgluegen` error, but there's still the error with regards to `GLProfile` in the original post.
```
LD_LIBRARY_PATH=~/.runelite/repository2:$LD_LIBRARY_PATH
```

These are the libraries inside `.runelite/repository2`
```
~/.runelite/repository2
❯ tree
.
├── aopalliance-1.0.jar
├── archive-patcher-1.0.jar
├── client-1.7.8.1.jar
├── client-patch-1.7.8.1.jar
├── commons-csv-1.4.jar
├── commons-lang3-3.7.jar
├── commons-text-1.2.jar
├── discord-1.4.jar
├── gluegen-rt-2.4.0-rc-20200429.jar
├── gluegen-rt-2.4.0-rc-20200429-natives-linux-amd64.jar
├── gluegen-rt-2.4.0-rc-20200429-natives-windows-amd64.jar
├── gluegen-rt-2.4.0-rc-20200429-natives-windows-i586.jar
├── gluegen-rt-natives-macosx-2.4.0-rc-20210117.jar
├── gson-2.8.5.jar
├── guava-23.2-jre.jar
├── guice-4.1.0-no_aop.jar
├── http-api-1.7.8.1.jar
├── javax.inject-1.jar
├── jna-4.5.1.jar
├── jna-platform-4.5.1.jar
├── jocl-1.0.jar
├── jocl-1.0-macos-arm64.jar
├── jocl-1.0-macos-x64.jar
├── jogl-all-2.4.0-rc-20200429.jar
├── jogl-all-2.4.0-rc-20200429-natives-linux-amd64.jar
├── jogl-all-2.4.0-rc-20200429-natives-windows-amd64.jar
├── jogl-all-2.4.0-rc-20200429-natives-windows-i586.jar
├── jogl-all-natives-macosx-2.4.0-rc-20210117.jar
├── jopt-simple-5.0.1.jar
├── jsr305-3.0.2.jar
├── logback-classic-1.2.3.jar
├── logback-core-1.2.3.jar
├── okhttp-3.7.0.jar
├── okio-1.12.0.jar
├── runelite-api-1.7.8.1.jar
├── slf4j-api-1.7.25.jar
├── substance-8.0.02.jar
└── trident-1.5.00.jar
```
