From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Sat, 31 Dec 2022 18:09:59 +0000
Message-ID: <207893.rc1059668379@nixpkgs.nixlore.dev>
In-Reply-To: <207893.rc1059522645@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.rc1059522645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1059668379
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
> @@ -0,0 +1,136 @@
> [...]
> ++      if (__glibc_unlikely (GLRO(dl_debug_mask) & DL_DEBUG_LIBS))
> ++        _dl_debug_printf("      check note namesz %x descsz %x\n", nhdr->n_namesz, nhdr->n_descsz);
> ++      const size_t noteSize = sizeof *nhdr + ALIGN_UP(nhdr->n_namesz, 4) + ALIGN_UP(nhdr->n_descsz, 4);
> ++      if (size < noteSize) break;
> ++      size -= noteSize;
> ++      const char *nname = (const char *) (nhdr + 1);
> ++      const char *desc = (const char *) (nhdr + 1) + ALIGN_UP(nhdr->n_namesz, 4);
> ++      if (nhdr->n_namesz == sizeof ELF_NOTE_NIXOS

will try to add exhaustive documentation for the final patches. not going to do that just yet though, while it's still unclear whether there's any chance for this approach at all.

the basic idea is simple though: add an elf note to each DSO that contains a zero-terminated array of zero-terminated string pairs (soname, path), then check that note before doing filesystem lookups. most of the complexity is (of course) in patchelf, and in working around qemu bugs :confused:
