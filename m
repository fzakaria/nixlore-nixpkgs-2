From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Thu, 16 Nov 2023 06:49:30 +0000
Message-ID: <260161.c1813879361@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1813879361
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm not familiar with graalvm, I do find a hack for this issue, maybe @thiagokokada can weigh in to test whether this hack is valid:

Some inspiration from a random reddit post and those issues: 
https://www.reddit.com/r/javahelp/comments/17vtjbk/printing_unicode_characters/
https://github.com/oracle/graal/issues/2492
https://github.com/oracle/graal/issues/2398

And I do find https://github.com/oracle/graal/blob/master/substratevm/src/com.oracle.svm.core/src/com/oracle/svm/core/jdk/SystemInOutErrSupport.java it's using `System.getProperty("sun.stdout.encoding")`, so I thought if I added those two into build args, maybe it'd work. And indeed it seems to work..

```
    extraNativeImageBuildArgs = [
      "-H:+ReportExceptionStackTraces"
      "-J-Dsun.stdout.encoding=UTF-8"
      "-J-Dsun.stderr.encoding=UTF-8"
      "--no-fallback"
      "--native-image-info"
      "--enable-preview"
    ];
```

After I built bb with above args, 
```
> ./result/bin/bb -e '(System/getProperty "stdout.encoding")'
"UTF-8"

# unicode displayed correctly 
> ./result/bin/bb -e "(println \"你们\")" 
你们

# before it reported this
> nix run github:NixOS/nixpkgs/nixos-unstable#babashka-unwrapped -- -e '(System/getProperty "stdout.encoding")'
"ANSI_X3.4-1968"

# unicode not showing ??
> nix run github:NixOS/nixpkgs/nixos-unstable#babashka-unwrapped -- -e "(println \"你们\")"
??
```
