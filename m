From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 30 Dec 2022 21:18:24 +0000
Message-ID: <207893.rc1059522056@nixpkgs.nixlore.dev>
In-Reply-To: <207893.patch.f45568c82b85@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.patch.f45568c82b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1059522056
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -167,6 +169,7 @@ stdenv.mkDerivation ({
>    # out as the first output is an exception exclusive to glibc
>    outputs = [ "out" "bin" "dev" "static" ];
>  
> +  dontStrip = true;

We should comment why this is required
