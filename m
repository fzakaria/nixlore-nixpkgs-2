From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: Fix STEP format support
Date: Wed, 21 Sep 2022 16:09:36 +0000
Message-ID: <191824.c1253924510@nixpkgs.nixlore.dev>
In-Reply-To: <191824@nixpkgs.nixlore.dev>
References: <191824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191824#issuecomment-1253924510
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the path is hard coded

https://github.com/prusa3d/PrusaSlicer/blob/ec2f533e3a355a2452bf6bd551da84020c69d8f8/src/libslic3r/Format/STEP.cpp#L60-L61

And dlopen(3) says:

```
If filename contains a slash ("/"), then it is interpreted as a (relative or absolute) pathname. Otherwise, the dynamic linker searches for the library as follows (see [ld.so](https://linux.die.net/man/8/ld.so)(8) for further details):
```
I.e. with the relative path specified the dynamic linker step is skipped. We'd either need to patch https://github.com/prusa3d/PrusaSlicer/blob/ec2f533e3a355a2452bf6bd551da84020c69d8f8/src/libslic3r/Format/STEP.cpp#L60 to an equal assignment, so that the dynamic linker is used, and/or we could request a fix from upstream so that it respects the `SLIC3R_FHS flag`.
