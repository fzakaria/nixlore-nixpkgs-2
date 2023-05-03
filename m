From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Update Darwin bootstrap files
Date: Wed, 03 May 2023 00:40:00 +0000
Message-ID: <222717.c1532317029@nixpkgs.nixlore.dev>
In-Reply-To: <222717@nixpkgs.nixlore.dev>
References: <222717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222717#issuecomment-1532317029
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on an LLVM bump to LLVM 15 (in support of #229210), I ran into the following issues. They can be worked around, and I have, but it’s preferable if the bootstrap tools were updated to make the workarounds unneeded.

* `sigtools` needs updated to 0.1.3. LLVM 15 assumes it can call `codesign --sign`, but that’s not supported by the version in the bootstrap tools. Building `compiler-rt` fails due to missing support for `--sign`.
* `sigtools` on x86_64-darwin. LLVM 15 assumes that the version of `ld64` we have requires manual ad hoc signing regardless of platform. Building `compiler-rt` fails without `codesign`.
* CoreFoundation has definitions in `CFAvailability.h` that cause the build to fail. I believe this is related to https://github.com/llvm/llvm-project/issues/48757. Passing the flag to suppress the error does work (for now anyway).

Those are all I have found so far that have been blockers. My modifications for the bump allow it to use a different bootstrap compiler from the final one. It’s also written to play nicely with LLVM 11 even after #166401 is addressed.
