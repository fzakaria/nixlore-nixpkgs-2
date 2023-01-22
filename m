From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Sun, 22 Jan 2023 07:13:07 +0000
Message-ID: <211776.c1399419160@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399419160
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [No dice](https://github.com/NixOS/nixpkgs/pull/211776/checks?check_run_id=10795381432):
> 
> ```
>        > [ 71%] Linking CXX executable nheko
>        > /nix/store/i8rnhjwfzjwvdkbhzyldi81jvraiz232-binutils-2.39/bin/ld: nheko: hidden symbol `__aarch64_cas4_acq_rel' in /nix/store/pq4x2qmdfnr4y982zmxwjq61m40cnz5r-gcc-11.3.0/lib/gcc/aarch64-unknown-linux-gnu/11.3.0/libgcc.a(cas_4_4.o) is referenced by DSO
>        > /nix/store/i8rnhjwfzjwvdkbhzyldi81jvraiz232-binutils-2.39/bin/ld: final link failed: bad value
>        > collect2: error: ld returned 1 exit status
>        > make[2]: *** [CMakeFiles/nheko.dir/build.make:4119: nheko] Error 1
>        > make[1]: *** [CMakeFiles/Makefile2:150: CMakeFiles/nheko.dir/all] Error 2
>        > make: *** [Makefile:136: all] Error 2
>        For full logs, run 'nix log /nix/store/19hniicm81cv9pjh2i86pbswm42k001q-nheko-0.11.1.drv'.
> ```
> 
> I don't think this approach is going to work unless you add `-mno-outline-atomics` to all of `nheko`'s dependencies too.
> 
> Or we could just fix the bootstrap. 🤷

I think the canonical fix is to stick to `-lgcc` (and it works, see #212051).
