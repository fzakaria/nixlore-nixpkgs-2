From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Fri, 27 Oct 2023 17:59:58 +0000
Message-ID: <241692.c1783303029@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1783303029
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lines at issue are these ones:
> 
> https://github.com/NixOS/nixpkgs/pull/246577/files#diff-74e339544ee34942416cbd283da8e713600dbf0f7e0a97e43a9a5d4e54777351R131-R132
> 
> I think maybe this needs protecting with a `&& !stdenv.hostPlatform.isWasm`, because clang_rt.crt*.o don't appear to exist if I build it manually.

I tried that, but it didn’t actually work (see below).

> I don't know why it worked before the 11 -> 16 migration though, since llvmPackages_11.compiler-rt also appears to have these symlinks commands in it.

Something changed LLVM-side. The failure appears to be coming from their build system. I dug into it a bit over lunch but ran out of time. I’ll have some more bandwidth later today to look at it more closely. I plan to do that first before getting back to the other failures in Hydra.
