From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] android-tools: Fix build with protobuf-3.23
Date: Fri, 18 Aug 2023 04:40:42 +0000
Message-ID: <249692.rc1297997167@nixpkgs.nixlore.dev>
In-Reply-To: <249692.patch.3ff55b6c89e8@nixpkgs.nixlore.dev>
References: <249692@nixpkgs.nixlore.dev> <249692.patch.3ff55b6c89e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249692#discussion_r1297997167
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -16,6 +16,19 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix building with newer protobuf versions.
> +    (fetchpatch {
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/android-tools/-/raw/main/protobuf-23.patch";
> +      hash = "sha256-KznGgZdYT6e5wG3gtfJ6i93bYfp/JFygLW/ZzvXUA0Y=";
> +    })

- using `main` seems risky, as the patch probably will be deleted by them on the branch at some point; better fetch from a particular commit
- Not a big deal, but I'd personally use plain `fetchurl` instead of `fetchpatch`.  It's not a dynamically generated patch, so I see little use in the normalization, and plain hashing without touching contents is less confusing for people.
