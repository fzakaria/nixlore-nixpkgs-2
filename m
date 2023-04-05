From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.19.0-2 -> 1.19.0-3, use "predictable URLs" in `src.url`
Date: Wed, 05 Apr 2023 21:32:38 +0000
Message-ID: <224877.rc1159043558@nixpkgs.nixlore.dev>
In-Reply-To: <224877.rc1159034081@nixpkgs.nixlore.dev>
References: <224877@nixpkgs.nixlore.dev> <224877.rc1159034081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224877#discussion_r1159043558
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -25,13 +25,11 @@
> [...]
>    src = fetchurl {
> -    name = "${pname}-src-${version}.tar.gz";
> -    # see https://codeberg.org/forgejo/forgejo/releases
> -    url = "https://codeberg.org/attachments/2bf497db-fa91-4260-9c98-5c791b6b397c";
> -    hash = "sha256-neDIT+V3qHR8xgP4iy4TJQ6PCWO3svpSA7FLCacQSMI=";
> +    url = "https://codeberg.org/forgejo/forgejo/releases/download/v${version}/forgejo-src-${version}.tar.gz";
> +    hash = "sha256-u27DDw3JUtVJ2nvkKfaGzpYP8bpRnwc1LUVra8Epkjc=";
>    };

Ideally, we would build the frontend from source. This could be done using `buildNpmPackage`, but should probably happen outside a regular update.
