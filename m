From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add upstream patches for qemu-6.1 regressions
Date: Wed, 03 Nov 2021 15:50:17 +0000
Message-ID: <144446.rc742083227@nixpkgs.nixlore.dev>
In-Reply-To: <144446.patch.d222938650f2@nixpkgs.nixlore.dev>
References: <144446@nixpkgs.nixlore.dev> <144446.patch.d222938650f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144446#discussion_r742083227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -97,6 +97,16 @@ stdenv.mkDerivation rec {
> [...]
>        sha256 = "0lkzfc7gdlvj4rz9wk07fskidaqysmx8911g914ds1jnczgk71mf";
>      })
> +    (fetchpatch {
> +      name = "fix-crash-in-v9fs_walk.patch"; # remove with next release
> +      url = "https://gitlab.com/qemu-project/qemu/-/commit/f83df00900816476cca41bb536e4d532b297d76e.patch";
> +      sha256 = "sha256-LYGbBLS5YVgq8Bf7NVk7HBFxXq34NmZRPCEG79JPwk8=";
> +    })
> +    (fetchpatch {

Missing comments why we want those patches.
