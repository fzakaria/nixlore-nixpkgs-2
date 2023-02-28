From: "hinshun" <hinshun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Tue, 28 Feb 2023 16:26:43 +0000
Message-ID: <207893.rc1120358090@nixpkgs.nixlore.dev>
In-Reply-To: <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1120358090
X-GitHub-Login: hinshun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/ldcache.patch b/pkgs/development/tools/misc/patchelf/ldcache.patch
> @@ -0,0 +1,334 @@
> [...]
> ++        auto & noteShdr = shdrs.emplace_back();
> ++        wri(noteShdr.sh_name, sectionNames.size());
> ++        wri(noteShdr.sh_type, SHT_NOTE);
> ++        wri(noteShdr.sh_flags, SHF_ALLOC);
> ++        wri(noteShdr.sh_addr, noteAddr);
> ++        wri(noteShdr.sh_offset, noteOffset);
> ++        wri(noteShdr.sh_size, cacheSectionSize);
> ++        wri(noteShdr.sh_addralign, 4);

```suggestion
+        wri(noteShdr.sh_addralign, sectionAlignment);
```
