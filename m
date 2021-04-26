From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Mon, 26 Apr 2021 00:59:47 +0000
Message-ID: <120071.rc619912718@nixpkgs.nixlore.dev>
In-Reply-To: <120071.rc617985680@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev> <120071.rc617985680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#discussion_r619912718
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -182,6 +196,8 @@ in rec {
>        "-DWITH_TESTS=OFF"
>        # TODO breaks with sandbox, tries to download stuff with npm
>        "-DWITH_MGR_DASHBOARD_FRONTEND=OFF"
> +      # WITH_XFS has been set default ON from Ceph 16, keeping it optional in nixpkgs for now
> +      ''-DWITH_XFS=${if optLibxfs != null then "ON" else "OFF"}''

This isn't really a new occurrence of this pattern; it's fixing the existing one.

That said, it's definitely worth revisiting if we want to keep this optional; maybe we just want to require this on !Darwin.
