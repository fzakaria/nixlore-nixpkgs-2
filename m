From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Thu, 22 Apr 2021 00:44:20 +0000
Message-ID: <120071.rc617985680@nixpkgs.nixlore.dev>
In-Reply-To: <120071.patch.c3bd75c75255@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev> <120071.patch.c3bd75c75255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#discussion_r617985680
X-GitHub-Login: SuperSandro2000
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

Overriding packages with null is an anti pattern and new occurrences of it are strongly discouraged.
