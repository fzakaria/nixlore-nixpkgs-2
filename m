From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/freebsd/cc: make overrideable fixing nixpkgs eval
Date: Sat, 10 Apr 2021 20:03:07 +0000
Message-ID: <119076.c817195260@nixpkgs.nixlore.dev>
In-Reply-To: <119076@nixpkgs.nixlore.dev>
References: <119076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119076#issuecomment-817195260
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 preConfigure = ''
    fixCmakeFiles .
    substituteInPlace Modules/Platform/UnixPaths.cmake \                                                                                                                                        
      --subst-var-by libc_bin ${lib.getBin stdenv.cc.libc} \
      --subst-var-by libc_dev ${lib.getDev stdenv.cc.libc} \
      --subst-var-by libc_lib ${lib.getLib stdenv.cc.libc}
  ''
```

this code block failing, looks like parser do not like ``''`` for some reason
