From: "hinshun" <hinshun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Tue, 28 Feb 2023 16:26:21 +0000
Message-ID: <207893.rc1120357391@nixpkgs.nixlore.dev>
In-Reply-To: <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.patch.e54227ccb0aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1120357391
X-GitHub-Login: hinshun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/patchelf/ldcache.patch b/pkgs/development/tools/misc/patchelf/ldcache.patch
> @@ -0,0 +1,334 @@
> [...]
> ++
> ++    const auto noteSize = std::accumulate(
> ++        cache.begin(), cache.end(), 1, // extra trailing '\0'
> ++        [](auto acc, const auto & p) { return acc + p.first.size() + p.second.size() + 2; });
> ++
> ++    static const char NOTE_NAME[] = ".note.nixos.ldcache";
> ++    const auto nameSize = roundUp(strlen(ELF_NOTE_NIXOS) + 1, 4);
> ++    const auto descSize = roundUp(noteSize, 4);

```suggestion
+    const auto descSize = roundUp(noteSize, getPageSize());
```
