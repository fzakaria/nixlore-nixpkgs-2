From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Thu, 20 Aug 2020 12:23:07 +0000
Message-ID: <95808.c677631646@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-677631646
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Basically I wanted to open this issue to investigate if we can somehow load a different glibc for a library dependency of an executable (which might not be possible, I have no idea here). If that isn't possible then I guess we cannot do anything about such issues.

I did some basic research on this and unfortunately this doesn't seem possible in the way that I hoped. Our problem here seems to be called a "[diamond dependency](https://en.wikipedia.org/wiki/Dependency_hell#Problems)".

I guess linking `glibc` statically should work (`-Wl,-Bstatic -libc -Wl,-Bdynamic`?), but that would only make sense for specific packages like Mesa that often cause such conflicts. Similarly `libcapsule` and `dlmopen()` (from #31189) also sound interesting though that should also only make sense for specific packages (and doesn't seem to fully work for our use-case yet - though https://gitlab.collabora.com/vivek/libcapsule seems at least to be actively maintained).

> The libraries gets reused and that is what causes the breakage, I believe.

I didn't verify it but that surely seems to be the case.

> If you compile against some glibc version, you can run against any higher one – there's an insane level of compatibility in there – but not the other way around.

Good to know, I was surprised as I thought `glibc` wouldn't even be backward compatible but it turns out that the reported functions where only moved, not removed ([source](https://sourceware.org/legacy-ml/libc-alpha/2019-08/msg00029.html)):
> * The functions clock_gettime, clock_getres, clock_settime,
  clock_getcpuclockid, clock_nanosleep were removed from the librt library
  for new applications (on architectures which had them).  Instead, the
  definitions in libc will be used automatically, which have been available
  since glibc 2.17.

Though there often are a few breaking changes: [API/ABI changes review for glibc](https://abi-laboratory.pro/?view=timeline&l=glibc)

> IIRC some libGLs also use other libraries like libstdc++ and even some libwayland-*.

Indeed. #95806 is caused by libstdc++. That unfortunately makes everything more complicated... :o

> Well, better look at older threads like #31189

Do you think I should close this issue? My intention was to find a general solution for the diamond dependency problem (at least for `glibc`), rather than a solution for the problems introduced though `/run/opengl-driver/`. But since a suitable solution for this issue might not even exist we can also close it.
