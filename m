From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Wed, 28 Apr 2021 12:00:17 +0000
Message-ID: <120071.rc622106254@nixpkgs.nixlore.dev>
In-Reply-To: <120071.rc617985680@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev> <120071.rc617985680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#discussion_r622106254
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

In general, I think the view is that we'd prefer that packages which are in the argumentset of a package are not defaulted to null. This is because it becomes much harder to notice when changes (e.g. renames, alias changes) break downstream packages, because the downstream packages continue to compile but silently omit functionality that used to be there.

This pattern has been used in the past to allow for disabling features by nulling out the dependencies; in general, we'd prefer a separate boolean flag (e.g. named `withLibxfs` or `withXfsSupport`) which then changes whether or not the package is actually used (e.g. in buildInputs).

withLibxfs can, for instance, then be defaulted to stdenv.isLinux.
