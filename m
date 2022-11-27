From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: Fix SSL error "unexpected eof while reading"
Date: Sun, 27 Nov 2022 10:59:33 +0000
Message-ID: <203227.rc1032909436@nixpkgs.nixlore.dev>
In-Reply-To: <203227.patch.75eb0688e8f1@nixpkgs.nixlore.dev>
References: <203227@nixpkgs.nixlore.dev> <203227.patch.75eb0688e8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203227#discussion_r1032909436
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -15,6 +15,9 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Fixes "Fatal: buffer too small" error
>      ./0001-Increase-imap_vprintf-buffer-size.patch
> +    # Fix #202595: SSL error "Socket error: ... unexpected eof while reading"
> +    # Source: https://sourceforge.net/p/isync/isync/ci/b6c36624f04cd388873785c0631df3f2f9ac4bf0/
> +    ./work-around-unexpected-EOF-error-messages-at-end-of-SSL-connections.patch

I would've preferred to fetch this patch directly from SourceForge but apparently that's not possible yet... :o
https://sourceforge.net/p/forge/feature-requests/614/

Edit: Arch Linux is also copying the patch: https://github.com/archlinux/svntogit-community/commit/db7b15117b7de96f09e33a0431f7dafa1f49e7dd
