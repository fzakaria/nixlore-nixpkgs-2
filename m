From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 14:59:48 +0000
Message-ID: <250435.rc1313150872@nixpkgs.nixlore.dev>
In-Reply-To: <250435.rc1312944329@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.rc1312944329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1313150872
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
> @@ -42,6 +43,19 @@ stdenv.mkDerivation rec {
>      hash = "sha256-2daXxTbpSUlig47y901JOkWRxbZGH4qrvNMepJbvS3o=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "nheko-fmt10.patch";
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/nheko/-/raw/1b0d5c9eff6409dfd82953f346546d36c288a4a9/nheko-0.11.3-fix-for-fmt-10.patch";

This is also fixed upstream by https://github.com/Nheko-Reborn/nheko/pull/1552, but our version needs this larger patch.
