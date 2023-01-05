From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Thu, 05 Jan 2023 12:03:07 +0000
Message-ID: <208614.rc1062401395@nixpkgs.nixlore.dev>
In-Reply-To: <208614.patch.df5d6a371ae1@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev> <208614.patch.df5d6a371ae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#discussion_r1062401395
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -78,6 +78,68 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-K7XNneDZjLpZh/C908+5uYsB/0oIdgQqmk0yJrdQLG4=";
> +    })
> +    (fetchpatch {
> +      name = "CVE-2022-2601.CVE-2022-3775.7.patch";
> +      url = "https://git.savannah.gnu.org/cgit/grub.git/patch/?id=1d2015598cc7a9fca4b39186273e3519a88e80c7";
> +      sha256 = "sha256-s4pZtszH4b/0u85rpzVapZmNQdYEq/wW06SQ3PW/1aU=";
> +    })
> +    # Patch 8 should be https://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=93a786a00163e50c29f0394df198518617e1c9a5

Looking at the patch, is this not something that could apply on grub2_efi? Why would we have removed entirely the shim logic from our source tree...?
I'm probably missing some context here.
