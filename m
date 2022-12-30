From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 30 Dec 2022 21:20:03 +0000
Message-ID: <207893.rc1059522368@nixpkgs.nixlore.dev>
In-Reply-To: <207893.rc1059522056@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev> <207893.rc1059522056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#discussion_r1059522368
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -167,6 +169,7 @@ stdenv.mkDerivation ({
>    # out as the first output is an exception exclusive to glibc
>    outputs = [ "out" "bin" "dev" "static" ];
>  
> +  dontStrip = true;

it's not, that's just a debugging aid (like everything else except the two patches and hooking them into their respective derivations) (and the stdenv hook)
