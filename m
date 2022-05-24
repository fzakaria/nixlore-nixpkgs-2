From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: patch for CVE-2022-1304
Date: Tue, 24 May 2022 14:19:13 +0000
Message-ID: <172815.rc880574279@nixpkgs.nixlore.dev>
In-Reply-To: <172815.rc880359378@nixpkgs.nixlore.dev>
References: <172815@nixpkgs.nixlore.dev> <172815.rc880359378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172815#discussion_r880574279
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -23,15 +23,20 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      name = "CVE-2022-1304.patch";
> +      url = "https://git.kernel.org/pub/scm/fs/ext2/e2fsprogs.git/patch/?id=ab51d587bb9b229b1fade1afd02e1574c1ba5c76";
> +      sha256 = "sha256-YEEow34/81NBOc6F6FS6i505FCQ7GHeIz0a0qWNs7Fg=";
> +    })
> +  ] ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [
> +    (fetchpatch {
>        url = "https://raw.githubusercontent.com/void-linux/void-packages/9583597eb3e6e6b33f61dbc615d511ce030bc443/srcpkgs/e2fsprogs/patches/fix-glibcism.patch";

https://github.com/NixOS/nixpkgs/pull/174278
