From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maven: refactor
Date: Tue, 20 Jun 2023 17:13:10 +0000
Message-ID: <238764.rc1235568647@nixpkgs.nixlore.dev>
In-Reply-To: <238764.rc1235495129@nixpkgs.nixlore.dev>
References: <238764@nixpkgs.nixlore.dev> <238764.rc1235495129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238764#discussion_r1235568647
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -1,21 +1,43 @@
> [...]
>  
> -  builder = ./builder.sh;
> -
>    src = fetchurl {
> -    url = "mirror://apache/maven/maven-3/${version}/binaries/${pname}-${version}-bin.tar.gz";
> -    sha256 = "sha256-gJ7zIgxtF5GVwGwyTLmm002Oy6Vmxc/Y64MWe8A0EX0=";
> +    url = "mirror://apache/maven/maven-3/${finalAttrs.version}/binaries/${finalAttrs.pname}-${finalAttrs.version}-bin.tar.gz";
> +    hash = "sha256-gJ7zIgxtF5GVwGwyTLmm002Oy6Vmxc/Y64MWe8A0EX0=";

Thank you for explaining. That part makes sense to me. I mean that if someone does override `pname` and `version`, then this source will be broken since the hash will likely be different, so I feel these should not be overridden here.
