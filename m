From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add a simpler explanation of dependencies
Date: Thu, 09 Feb 2023 20:50:19 +0000
Message-ID: <213403.rc1102009821@nixpkgs.nixlore.dev>
In-Reply-To: <213403.rc1099511332@nixpkgs.nixlore.dev>
References: <213403@nixpkgs.nixlore.dev> <213403.rc1099511332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213403#discussion_r1102009821
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,6 +116,65 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> +- [setup hooks](#ssec-setup-hooks), for example [`makeWrapper`](#fun-makeWrapper)
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for build scripts (with the `--build` flag), which can be the case for e.g. `perl`
> +
> +Add dependencies to `buildInputs` if they will end up copied or linked into the final output or otherwise used at runtime:
> +- libraries used by compilers, for example `zlib`,
> +- interpreters needed by [`patchShebangs`](#patch-shebangs.sh) for scripts which are installed, which can be the case for e.g. `perl`
> +
> +Note that these criteria are not incompatible: for example software using Wayland usually needs the `wayland` library at runtime (so `wayland` should be added to `buildInputs`) but also executes the `wayland-scanner` program as part of the build to generate code (so `wayland` should also be added to `nativeBuildInputs`).

cool, I didn't know you could do that, it looks nice :)
