From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstdc++.so.6 from GCC requires GLIBC_2.33 but gets linked with glibc-2.32
Date: Tue, 21 Sep 2021 16:27:54 +0000
Message-ID: <138821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138821
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JNI libraries which need `libstdc++.so.6` fail to load under IntelliJ IDEA. 
Seems like something is wrong with gcc package or the way LD_LIBRARY_PATH is defined in the jetbrains formula.

Error messages look like

```
 java.lang.UnsatisfiedLinkError: java.lang.UnsatisfiedLinkError: /tmp/librocksdbjni18325293990181609010.so: 
/nix/store/jsp3h3wpzc842j0rz61m5ly71ak6qgdn-glibc-2.32-54/lib/libc.so.6: version `GLIBC_2.33' not found 
(required by /nix/store/vyqnqbp3yczrzjx2byk6p680q3mzanyw-gcc-10.3.0-lib/lib/libstdc++.so.6)
```

A quick search over the issues shows that other people experience similar linking issues with other software: 

1. https://github.com/NixOS/nixpkgs/issues/85921#issuecomment-901099981
2. https://github.com/NixOS/nixpkgs/issues/134679#issuecomment-902321206

etc

At the same time everything works in FHS environments, for some reason glibc version is correct there:

```
❯ ls -la /usr/lib|grep libc
lrwxrwxrwx    79 nobody nogroup  1 Jan  1970  libc-2.33.so -> /nix/store/4ikqdj43z39bchjfr462izwbh2w3nbnm-javaenv-usr-target/lib/libc-2.33.so
```

I'm not sure if this problem is related to IDEA or stdenv/gcc, but I noticed that the formula for Android Studio uses FHS env, maybe IDEA should do that as well?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138821
