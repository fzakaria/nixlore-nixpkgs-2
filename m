From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: re-add USE_SYSTEM_FREETYPE functionality
Date: Sat, 12 Aug 2023 19:17:06 +0000
Message-ID: <248753.rc1292449435@nixpkgs.nixlore.dev>
In-Reply-To: <248753.patch.01798aaccea5@nixpkgs.nixlore.dev>
References: <248753@nixpkgs.nixlore.dev> <248753.patch.01798aaccea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248753#discussion_r1292449435
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
> @@ -64,6 +64,14 @@ in stdenv'.mkDerivation rec {
>        url = "https://github.com/doronbehar/MuseScore/commit/f48448a3ede46f5a7ef470940072fbfb6742487c.patch";
>        hash = "sha256-UEc7auscnW0KMfWkLKQtm+UstuTNsuFeoNJYIidIlwM=";
>      })
> +    # Upstream removed the option to use system freetype in v4.1.0,
> +    # which caused crashes as the bundled version is outdated, see #244409.
> +    # For now apply the patch manually. The fix has been merged upstream,
> +    # so we can remove this patch with the next version.

Links that I think are important to put here:

- https://github.com/musescore/MuseScore/issues/11572
- https://github.com/musescore/MuseScore/issues/18795
