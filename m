From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdfstudio change java
Date: Thu, 20 Jan 2022 21:03:24 +0000
Message-ID: <155938.rc789148543@nixpkgs.nixlore.dev>
In-Reply-To: <155938.patch.c1d1cdfe13df@nixpkgs.nixlore.dev>
References: <155938@nixpkgs.nixlore.dev> <155938.patch.c1d1cdfe13df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155938#discussion_r789148543
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,82 +1,78 @@
> [...]
> +let year = "2021";
> +in
> +stdenv.mkDerivation rec {
>    pname = "pdfstudio";
> -  version = "${year}.${major}.${minor}";
> -  autoPatchelfIgnoreMissingDeps = true;
> +  version = "${year}.1.2";
> +  autoPatchelfIgnoreMissingDeps = false;

Setting this to a non-null value actually enables it: https://github.com/NixOS/nixpkgs/blob/2ed91b734904f854a33ca939b2ee7310c8980c4d/pkgs/build-support/setup-hooks/auto-patchelf.sh#L357

It set to false by default, so the line can just be removed.
