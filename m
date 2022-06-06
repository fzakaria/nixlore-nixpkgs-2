From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Mon, 06 Jun 2022 07:51:32 +0000
Message-ID: <176253.rc889906999@nixpkgs.nixlore.dev>
In-Reply-To: <176253.patch.ffb456ae61d1@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev> <176253.patch.ffb456ae61d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#discussion_r889906999
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -5,7 +5,10 @@
>  # (e.g. due to minor changes in the compression algorithm, or changes
>  # in timestamps).
>  
> -{ lib, fetchurl, unzip }:
> +# Have to pull in glibcLocales for unzip in setup-hook.sh to handle
> +# UTF-8 aware locale:

Please move the comment to nativeBuildInputs.
