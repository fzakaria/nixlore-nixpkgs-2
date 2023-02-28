From: "hinshun" <hinshun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Tue, 28 Feb 2023 16:26:34 +0000
Message-ID: <207893.rc1120357796@nixpkgs.nixlore.dev>
In-Reply-To: <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1120357796
X-GitHub-Login: hinshun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/ldcache.patch b/pkgs/development/tools/misc/patchelf/ldcache.patch
> @@ -0,0 +1,334 @@
> [...]
> ++
> ++        auto & notePhdr = phdrs.emplace_back();
> ++        wri(notePhdr.p_type, PT_NOTE);
> ++        wri(notePhdr.p_offset, noteOffset);
> ++        wri(notePhdr.p_vaddr, wri(notePhdr.p_paddr, noteAddr));
> ++        wri(notePhdr.p_filesz, wri(notePhdr.p_memsz, cacheSectionSize));
> ++        wri(notePhdr.p_flags, PF_R);
> ++        wri(notePhdr.p_align, 4);

```suggestion
+        wri(notePhdr.p_align, getPageSize());
```
