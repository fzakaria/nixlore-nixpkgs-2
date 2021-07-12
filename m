From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Mon, 12 Jul 2021 21:26:50 +0000
Message-ID: <129503.c878608579@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-878608579
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently compiling your newest head (LLVM11, Rustc 1.51) but I'm still seeing lots of `Function control flow change detected (hash mismatch)` in the log.

Between the two build logs I had, there was a lot more of such warnings when using the newer compiler versions. I suspect the current warnings are from different build options, and since those are not tied to anything performance critical they do not really hurt. They can silenced with a diagnostic related flag to Clang but that really does not need to be done. 


> Why aren't we just doing our own profiling run and generating the data ourselves during the build?

We could do this but as others have mentioned it costs the ability to be deterministic. With doing the profiling twice on the same machine, I could produce different profiles. With how we are now, determinism is mostly limited to the compiler failing us. https://bugzilla.mozilla.org/show_bug.cgi?id=885777 In the future things should get better, either as Clang gets better with code generation or upstream decides to work around non-deterministic code generation. With doing our own profiling we will never be able to be deterministic purely from how sensitive profiling is.

However, I am fine trying to implement PGO doing our own profiling and generating if that is what the consensus wants.
