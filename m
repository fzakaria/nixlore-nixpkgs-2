From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: apply security patches
Date: Fri, 06 Jan 2023 09:35:08 +0000
Message-ID: <208614.rc1063276519@nixpkgs.nixlore.dev>
In-Reply-To: <208614.rc1062401395@nixpkgs.nixlore.dev>
References: <208614@nixpkgs.nixlore.dev> <208614.rc1062401395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208614#discussion_r1063276519
X-GitHub-Login: LeSuisse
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

In fact we are missing the patch for CVE-2022-28735 which explains why it does not apply.
