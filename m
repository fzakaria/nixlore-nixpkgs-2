From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Thu, 21 Jan 2021 06:21:12 +0000
Message-ID: <107747.c764409851@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-764409851
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk perhaps you could share your point of view regarding our blas vs darwin's `Accelerate`'s version of blas?

We should avoid specific BLAS/LAPACK implementations in derivations, because we have a mechanism that makes it easy to override what implementation is used. See:

https://nixos.org/manual/nixpkgs/stable/#sec-overlays-alternatives-blas-lapack

If derviations use a specific BLAS or LAPACK implementation, then overriding them becomes harder.

Regardless of the override mechanism, one would normally want to use Accelerate on macOS, since it is the most-optimized BLAS/LAPACK implementation on Apple hardware. Though there are some limitations -- if I recall correctly, Accelerate does not provide the LAPACKE interface, so a LAPACKE -> LAPACK shim is needed.

Since I don't have a Mac anymore, I am afraid I am of little help here. The only thing I could think of is that the linker is searching  the wrong library. In your first comment, `/System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib` is mentioned. Could you check if there is a `libLAPACK.dylib` in the same directory? If so, you could use `nm` to inspect if the missing symbol is in `libLAPACK.dylib`. If it has `_dlartg_`, the problem is possibly that the program should be linked against `libLAPACK.dylib` instead (since `dlartg` is a LAPACK function).
