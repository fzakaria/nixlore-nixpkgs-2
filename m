From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsMusl.firefox: fix build
Date: Wed, 26 Apr 2023 10:46:05 +0000
Message-ID: <198773.rc1177697237@nixpkgs.nixlore.dev>
In-Reply-To: <198773.rc1161752433@nixpkgs.nixlore.dev>
References: <198773@nixpkgs.nixlore.dev> <198773.rc1161752433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198773#discussion_r1177697237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -228,6 +230,11 @@ buildStdenv.mkDerivation ({
>        url = "https://raw.githubusercontent.com/canonical/firefox-snap/5622734942524846fb0eb7108918c8cd8557fde3/patches/fix-ftbfs-newer-cbindgen.patch";
>        hash = "sha256-+wNZhkDB3HSknPRD4N6cQXY7zMT/DzNXx29jQH0Gb1o=";
>      })
> +  ] ++ [
> +    (fetchpatch {
> +      url = "https://git.alpinelinux.org/aports/plain/community/firefox/avoid-redefinition.patch?id=2f620d205ed0f9072bbd7714b5ec1b7bf6911c12";
> +      hash = "sha256-fLUYaJwhrC/wF24HkuWn2PHqz7LlAaIZ1HYjRDB2w9A=";
> +    })

Though this patch is really trivial, so I don't think it would cause issues even when applying over the long term.
