From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 07 Jan 2024 14:18:18 +0000
Message-ID: <248547.c1880072582@nixpkgs.nixlore.dev>
In-Reply-To: <248547@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#issuecomment-1880072582
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please make this patch opt-in (off-by-default for pkgs.glibc -- you can add a pkgs.glibc-with-fallback if you like).

I like the `glibc-with-fallback` idea, but I fear this is going to be limit the use-cases that could benefit from the patch. ~~Because of libc mixing. Example: we even if set the interpreters of `cudaPackages` libraries and of the DSOs in `torchWithCuda`, the python interpreter's `libc` would still be loaded first. So it's not enough to rebuild `torchWithCuda`, we'd have to build a separate `python` and its reverse dependencies in order to make `torchWithCuda` support `LD_FALLBACK_PATH`~~ Sorry my brain's boiling, I meant `ld.so`, but actually I'm now not sure which `ld.so` is going to be used when loading `torch_cuda.so` and which for loading `libcuda.so`&c. I'll edit the message when I'm sane again


I'm going to play with this PR some more, but personally I'm leaning towards supporting the merge even as is. I think it's very important for supporting the FHS distributions. The conversation with glibc maintainers is something that can happen in parallel

The timeline could be:

0. Acknowledge that `LD_LIBRARY_PATH` has ambiguous semantics: the way it behaves currently is it overrides the search paths, which the name doesn't necessarily suggest. We're trying to utilize this variable for two very different needs: overriding a service, and registering the missing services. The first is well supported, the second is currently unsupported and forces us to use hacks such as nixglhost or nixGL.
1. Start by making Nixpkgs support a custom variable, `LD_FALLBACK_PATH`.
2. Work out, together with glibc people, a generic way to support the "missing services" use-case, some of the options being: `LD_FALLBACK_PATH`, an explicit `LD_OVERRIDE_PATH`, re-evaluation of `DT_RUNPATH`'s priority.
   1. NixOS-specific: we'd benefit from having `DT_RUNPATH` prioritized over `LD_LIBRARY_PATH` in that the third party distributions' `LD_LIBRARY_PATH` abuse would stop breaking Nixpkgs-built software. I don't know what exactly the cons are
