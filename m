From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Tue, 15 Aug 2023 16:55:06 +0000
Message-ID: <248581.c1679290221@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1679290221
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to remove "lib" as a dependency of "out"

```sh
# normal
❯ nix path-info --recursive --closure-size -h ./result
/nix/store/5cfwfnp4capzbjmkkrl7a6shvaghgj3h-xgcc-12.3.0-libgcc   139.1K
/nix/store/748caky83gr4pyrhircvi4llx99ja6z9-libunistring-1.1       1.8M
/nix/store/v5llm7rmipvg487yvgb15q0m2jxrihq3-libidn2-2.3.4          2.1M
/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8          31.1M
/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc    139.1K
/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib        38.8M
/nix/store/cxiwpf1y5jih9i0yqfxghhpxnvfwzi56-veilid-0.1.7-lib     581.2M
/nix/store/85hlq7pk8nzapgl7fc3wicgbdqwcw1sc-veilid-0.1.7         604.3M

# with default "bin" output
❯ nix path-info --recursive --closure-size -h ./result-bin
/nix/store/5cfwfnp4capzbjmkkrl7a6shvaghgj3h-xgcc-12.3.0-libgcc   139.1K
/nix/store/748caky83gr4pyrhircvi4llx99ja6z9-libunistring-1.1       1.8M
/nix/store/v5llm7rmipvg487yvgb15q0m2jxrihq3-libidn2-2.3.4          2.1M
/nix/store/ibp4camsx1mlllwzh32yyqcq2r2xsy1a-glibc-2.37-8          31.1M
/nix/store/kbjir9mdrz2w1f7kl4ikisg491x2xd1y-gcc-12.3.0-libgcc    139.1K
/nix/store/4igdc32rmnijcra8y3r1h42987ghzag2-gcc-12.3.0-lib        38.8M
/nix/store/17j11f2i7pwvc7kpgmyz5jni5v19qyrk-veilid-0.1.7-bin      61.8M
```
