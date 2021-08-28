From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: add patch: false alarm for non overlapping sections
Date: Sat, 28 Aug 2021 04:08:35 +0000
Message-ID: <106340.rc697803304@nixpkgs.nixlore.dev>
In-Reply-To: <106340.patch.f9d5e1c8278c@nixpkgs.nixlore.dev>
References: <106340@nixpkgs.nixlore.dev> <106340.patch.f9d5e1c8278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106340#discussion_r697803304
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch b/pkgs/development/tools/misc/patchelf/PR230-fix-false-alarm-for-non-overlapping-sections.patch
> @@ -0,0 +1,42 @@
> [...]
> +         std::string sectionName = i.first;
> +         auto & shdr = findSection(sectionName);
> +@@ -721,7 +722,7 @@ void ElfFile<ElfFileParamNames>::writeReplacedSections(Elf_Off & curOff,
> +                 shdr.sh_addralign = orig_shdr.sh_addralign;
> +
> +             for (unsigned int j = 0; j < phdrs.size(); ++j)
> +-                if (rdi(phdrs[j].p_type) == PT_NOTE) {
> ++                if (rdi(phdrs[j].p_type) == PT_NOTE && noted_phdrs.find(j) == noted_phdrs.end()) {

I can also make a release of patchelf itself.
