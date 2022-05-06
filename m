From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] R 4.2.0
Date: Fri, 06 May 2022 00:43:10 +0000
Message-ID: <171597.c1119166625@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597#issuecomment-1119166625
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A lot of the new failures seem to be timeouts (hitting Hydra's 2hr limit!), meaning that we should probably look for a root cause before the next mass rebuild.

Some of these are random Hydra failures (e.g., AlleleShift) but looks like most of them are downstream of rJava. Specifically, they're downstream of rJava and have onLoads like this (from CBSr):
```
.onLoad = function(libname, pkgname) {
  rJava::.jpackage(pkgname, lib.loc = libname)
  rJava::.jaddClassPath(system.file("java",package="CBSr"))
}
```
This causes it to hang during the package load test.
