From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 15.2.10 -> 16.2.1
Date: Wed, 28 Apr 2021 07:10:45 +0000
Message-ID: <120071.rc621876818@nixpkgs.nixlore.dev>
In-Reply-To: <120071.rc617985680@nixpkgs.nixlore.dev>
References: <120071@nixpkgs.nixlore.dev> <120071.rc617985680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120071#discussion_r621876818
X-GitHub-Login: johanot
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

Agree with @lukegb here. I wasn't really planning to fixup the package inputs in this PR. My only goal is to ensure that the existing behavior is preserved while upgrading. A general cleanup of the expression could be nice, but I hope that won't hold back the bump of Ceph versions here.
