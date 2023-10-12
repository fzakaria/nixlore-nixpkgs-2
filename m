From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trinitycore_{335,434,rolling}: init
Date: Thu, 12 Oct 2023 00:33:31 +0000
Message-ID: <247779.rc1355914335@nixpkgs.nixlore.dev>
In-Reply-To: <247779@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779#discussion_r1355914335
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetch7z/default.nix b/pkgs/build-support/fetch7z/default.nix
> @@ -0,0 +1,86 @@
> +# This function downloads and unpacks an archive file, such as a zip
> +# or tar file. This is primarily useful for dynamically generated
> +# archives, such as GitHub's /archive URLs, where the unpacked content
> +# of the zip file doesn't change, but the zip file itself may
> +# (e.g. due to minor changes in the compression algorithm, or changes
> +# in timestamps).
> +
> +{ lib, fetchurl, p7zip }:

Might I suggest bsdtar from libarchive instead? bsdtar unpacks quite a lot of file types, including as far as I can tell every format that p7zip supports: https://github.com/libarchive/libarchive#supported-formats
