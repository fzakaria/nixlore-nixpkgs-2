From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.19.0-2 -> 1.19.0-3, use "predictable URLs" in `src.url`
Date: Wed, 05 Apr 2023 21:25:28 +0000
Message-ID: <224877.rc1159037241@nixpkgs.nixlore.dev>
In-Reply-To: <224877.rc1159034081@nixpkgs.nixlore.dev>
References: <224877@nixpkgs.nixlore.dev> <224877.rc1159034081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224877#discussion_r1159037241
X-GitHub-Login: emilylange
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

`fetchFromGitea` needs a `rev`, but this URL doesn't. We are using a release artifact/tarball.

I can reach back to explain why, if you are interested.
But the tl;dr; is forgejo provides release tarballs, that already include the frontend.
So we don't need to build everything from source. Similarly to Gitea[^1].

If you go to https://codeberg.org/forgejo/forgejo/releases/tag/v1.19.0-3 you can compare [Source Code (TAR.GZ)](https://codeberg.org/forgejo/forgejo/archive/v1.19.0-3.tar.gz) with [forgejo-src-1.19.0-3.tar.gz](https://codeberg.org/attachments/8538f5e0-fe73-4257-810a-ee6f0339914c)

[^1]: https://github.com/NixOS/nixpkgs/blob/9c8ff8b426a8b07b9e0a131ac3218740dc85ba1e/pkgs/applications/version-management/gitea/default.nix#L24-L28
