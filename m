From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.7.2 -> 2.8.0
Date: Wed, 05 Jul 2023 18:18:24 +0000
Message-ID: <229267.rc1253470101@nixpkgs.nixlore.dev>
In-Reply-To: <229267.patch.657a4d4ed145@nixpkgs.nixlore.dev>
References: <229267@nixpkgs.nixlore.dev> <229267.patch.657a4d4ed145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229267#discussion_r1253470101
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/krusader/default.nix b/pkgs/applications/file-managers/krusader/default.nix
> @@ -15,13 +15,18 @@
> [...]
>    src = fetchurl {
>      url = "mirror://kde/stable/${pname}/${version}/${pname}-${version}.tar.xz";
> -    hash = "sha256-QaOaQ7PELdHR7K6obfMMr/agYf7MHWb2CFmyo8qXYQk=";
> +    hash = "sha256-jkzwWpMYsLwbCUGBG5iLLyuwwEoNHjeZghKpGQzywpo=";
>    };
>  
> +  patches = [
> +    # Fix compilation error due to forceful header include

This feels a bit hacky because we do have `<KCompletion/kcompletion_version.h>` and `<KArchive/karchive_version.h>` in their respective derivations, but they don't seem to be picked up by the build.
