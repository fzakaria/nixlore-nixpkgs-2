From: "ftk" <ftk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krusader: 2.7.2 -> 2.8.0
Date: Wed, 05 Jul 2023 18:30:53 +0000
Message-ID: <229267.rc1253482744@nixpkgs.nixlore.dev>
In-Reply-To: <229267.rc1253470101@nixpkgs.nixlore.dev>
References: <229267@nixpkgs.nixlore.dev> <229267.rc1253470101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229267#discussion_r1253482744
X-GitHub-Login: ftk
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

They do get picked up in the build, but only if KCompletion/karchive is specified as dependency in CMake. The problem is compat.h is included in every file, even those that don't depend on karchive. In other distros this works because all headers are in one place. But in nix case CMake doesn't pass the needed `-I` option to find the header so it results in errors.
