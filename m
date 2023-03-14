From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Tue, 14 Mar 2023 10:56:29 +0000
Message-ID: <195511.rc1135361714@nixpkgs.nixlore.dev>
In-Reply-To: <195511.rc1129773287@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.rc1129773287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r1135361714
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -306,6 +313,26 @@ in
> [...]
> +
> +        Note that this includes _all_ the derivations, down from the
> +        included applications to their sources, the compilers used to
> +        build them, and even the bootstrap compiler used to compile
> +        the compilers. This increases the size and build/download time
> +        of the system drastically: a minimal configuration with no
> +        extra services enabled grows from ~670MiB in size to 13.5GiB,
> +        and takes proportionally longer to build.

You're absolutely right. Building the system entirely from scratch without substitution should take pretty much the same amount of time as before.
