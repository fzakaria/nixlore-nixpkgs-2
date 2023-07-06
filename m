From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] db: fix build on Darwin and clang 16
Date: Thu, 06 Jul 2023 21:13:16 +0000
Message-ID: <241178.rc1254925411@nixpkgs.nixlore.dev>
In-Reply-To: <241178.patch.38018514e88f@nixpkgs.nixlore.dev>
References: <241178@nixpkgs.nixlore.dev> <241178.patch.38018514e88f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241178#discussion_r1254925411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/db/db-4.8.nix b/pkgs/development/libraries/db/db-4.8.nix
> @@ -1,9 +1,10 @@
> [...]
> +{ lib, stdenv, fetchurl, autoreconfHook, ... } @ args:
>  
>  import ./generic.nix (args // {
>    version = "4.8.30";
>    sha256 = "0ampbl2f0hb1nix195kz1syrqqxpmvnvnfvphambj7xjrl3iljg0";
> -  extraPatches = [ ./clang-4.8.patch ./CVE-2017-10140-4.8-cwd-db_config.patch ];
> +  extraPatches = [ ./clang-4.8.patch ./CVE-2017-10140-4.8-cwd-db_config.patch ]
> +    ++ lib.optionals stdenv.isDarwin [ ./darwin-mutexes-4.8.patch ];

We can't make the patch unconditional?
