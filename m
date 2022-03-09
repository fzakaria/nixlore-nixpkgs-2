From: "nbr" <nbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wkhtmltopdf-bin: init at 0.12.6-1
Date: Wed, 09 Mar 2022 22:13:06 +0000
Message-ID: <144539.rc823136084@nixpkgs.nixlore.dev>
In-Reply-To: <144539.rc823039044@nixpkgs.nixlore.dev>
References: <144539@nixpkgs.nixlore.dev> <144539.rc823039044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144539#discussion_r823136084
X-GitHub-Login: nbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix b/pkgs/tools/graphics/wkhtmltopdf-bin/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchurl, wkhtmltopdf, xar, cpio }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "wkhtmltopdf-bin";
> +  version = "0.12.6-1";

It looks like [0.12.6-2](https://github.com/wkhtmltopdf/packaging/releases/tag/0.12.6-2) was a macOS-specific release and it doesn't contain binaries for Linux. `0.12.6-2` appears to only make the build usable on macOS version < 10.14 (https://github.com/wkhtmltopdf/wkhtmltopdf/issues/4716). Otherwise, I'd prefer to use `0.12.6-1` since it contains binaries for Linux and macOS 10.13 has reached its end-of-life.

Is there another reason for that release that you had in mind?
