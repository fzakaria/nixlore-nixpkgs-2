From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2, zstd: Add enableStatic option
Date: Sun, 10 Sep 2023 22:49:28 +0000
Message-ID: <243161.rc1320877942@nixpkgs.nixlore.dev>
In-Reply-To: <243161.patch.e73b7f8d63d2@nixpkgs.nixlore.dev>
References: <243161@nixpkgs.nixlore.dev> <243161.patch.e73b7f8d63d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243161#discussion_r1320877942
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,7 +29,7 @@ in rec {
>    cctools_ = darwin.cctools;
>  
>    # Avoid debugging larger changes for now.
> -  bzip2_ = bzip2.override (args: { linkStatic = true; });
> +  bzip2_ = bzip2.override (args: { enableStatic = true; disableShared = true; });

Shouldn't `disableShared` instead be `enableShared`?
