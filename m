From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Thu, 01 Dec 2022 22:39:57 +0000
Message-ID: <202526.c1334537533@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1334537533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aes is not present in **any** Microarchitecture level, but here it is included in 3 of them, it should be removed. Not even building with -march=nehalem enables aes:

>     2. LAHF-SAHF, CMPXCHG16B.. etc should be enabled too. In fact:
>        gcc -msse3 -mssse3 -msse4.2 -msse4.1 -Q --help=target

This is not for what that list is used for. It does not directly map to march or mtune and also does not impact it. The main purpose of it is to feed predicates at the end of the file and turn on aes if the processor supports it. This is then used as a boolean ``stdenv.hostPlatform.avx2Support`` inside of a package.

Since --march=broadwell also does not enable the aes but it is listed above I just keep it like it is right now. If it turns out to be a problem we can change it in staging-next or the next staging run.
