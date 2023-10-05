From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 22:34:59 +0000
Message-ID: <259039.c1749747240@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749747240
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `MALLOC_*` env vars explicitly, since those are legacy ways to set tunables relevant to memory allocation
> 
> @edef1c Why "legacy"? On e.g. [gnu.org/software/libc/manual/html_node/Malloc-Tunable-Parameters.html](https://www.gnu.org/software/libc/manual/html_node/Malloc-Tunable-Parameters.html) it mentions nothing about them being legacy.

[gnu.org/software/libc/manual/html_node/Memory-Allocation-Tunables.html](https://www.gnu.org/software/libc/manual/html_node/Memory-Allocation-Tunables.html) describes every single one of these environment variable aliases as "superseded" by the tunables.

> Tunable glibc.malloc.check
> This tunable supersedes the MALLOC_CHECK_ environment variable and is identical in features.
> Tunable glibc.malloc.top_pad
> This tunable supersedes the MALLOC_TOP_PAD_ environment variable and is identical in features.
> Tunable glibc.malloc.perturb
> This tunable supersedes the MALLOC_PERTURB_ environment variable and is identical in features.
> Tunable glibc.malloc.mmap_threshold
> This tunable supersedes the MALLOC_MMAP_THRESHOLD_ environment variable and is identical in features.
> Tunable glibc.malloc.trim_threshold
> This tunable supersedes the MALLOC_TRIM_THRESHOLD_ environment variable and is identical in features.
> Tunable glibc.malloc.mmap_max
> This tunable supersedes the MALLOC_MMAP_MAX_ environment variable and is identical in features.
> Tunable glibc.malloc.arena_test
> This tunable supersedes the MALLOC_ARENA_TEST environment variable and is identical in features.
> Tunable glibc.malloc.arena_max
> This tunable supersedes the MALLOC_ARENA_MAX environment variable and is identical in features.
> Tunable glibc.cpu.hwcap_mask
> This tunable supersedes the LD_HWCAP_MASK environment variable and is identical in features.

It's not technically a hard guarantee, and certainly doesn't use the word "deprecated" anywhere, but I would be surprised if a new environment variable is proposed and accepted.
