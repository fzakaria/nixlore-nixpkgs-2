From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `i686`: with and without SSE2
Date: Sat, 31 Jul 2021 23:42:31 +0000
Message-ID: <132217.c890417329@nixpkgs.nixlore.dev>
In-Reply-To: <132217@nixpkgs.nixlore.dev>
References: <132217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132217#issuecomment-890417329
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC allows to enable SSE2 (and other extensions) using `-march`, which can be set using `platform.gcc.arch`:

> -march=CPU[+EXTENSION...]
>    This option specifies the target processor. The assembler will issue an error message if an attempt is made to assemble an instruction which will not execute on the target processor. The following processor names are recognized: i8086, i186, i286, i386, i486, i586, i686, pentium, pentiumpro, pentiumii, pentiumiii, pentium4, prescott, nocona, core, core2, k6, k6_2, athlon, opteron, k8, amdfam10, generic32 and generic64.
>
>    In addition to the basic instruction set, the assembler can be told to accept various extension mnemonics. For example, -march=i686+sse4+vmx extends i686 with sse4 and vmx. The following extensions are currently supported: mmx, sse, sse2, sse3, ssse3, sse4.1, sse4.2, sse4, avx, vmx, smx, xsave, aes, pclmul, fma, movbe, ept, 3dnow, 3dnowa, sse4a, sse5, svme, abm and padlock.
>
>    When the .arch directive is used with -march, the .arch directive will take precedent. 

But the option in question is `-mfpmath=sse` vs. `-mfpmath=387` (vs. experimental `-mfpmath=both`) which cannot
