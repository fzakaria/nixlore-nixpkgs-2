From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Thu, 09 Mar 2023 15:58:45 +0000
Message-ID: <207611.rc1131245345@nixpkgs.nixlore.dev>
In-Reply-To: <207611.rc1129403143@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.rc1129403143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1131245345
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
> +    # Support multiple debug dirs.
> +    # https://github.com/ianlancetaylor/libbacktrace/pull/100
> +    ./0002-libbacktrace-Allow-configuring-debug-dir.patch
> +    ./0003-libbacktrace-Support-multiple-build-id-directories.patch
> +
> +    # Support NIX_DEBUG_INFO_DIRS environment variable.
> +    ./0004-libbacktrace-Support-NIX_DEBUG_INFO_DIRS-environment.patch
> +  ];

> In a non-Nix context pkgconfig is often not required because the libraries are in global directories

Right, and in Nixpkgs, the cc-wrapper plays a similar role.

> I don't expect non-nixpkgs packages to expect pkgconfig for this, but rather it might be helpful for other nixpkgs packages that want to depend on libbacktrace.

We are usually trying to keep packages in Nixpkgs as close to upstream as possible. This typically means limiting patches to build or security fixes and Nix compatibility fixes.
