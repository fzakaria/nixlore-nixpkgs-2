From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Tue, 28 Jun 2022 04:22:59 +0000
Message-ID: <172009.rc908015904@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc906890805@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc906890805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r908015904
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
> @@ -10,5 +10,10 @@ buildMongoDB {
>    sha256 = "sha256-ebg3R6P+tjRvizDzsl7mZzhTfqIaRJPfHBu0IfRvtS8=";
>    patches = [
>      ./forget-build-dependencies-4-4.patch
> +   (fetchpatch {
> +      name = "mongodb-4.4.1-gcc11.patch";
> +      url = "https://raw.githubusercontent.com/gentoo/gentoo/7168257cad6ea7c4856b01c5703d0ed5b764367c/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch";

Sounds nice too, if it builds it builds!

Did you fully built it and run with https://github.com/NixOS/nixpkgs/pull/178820? 

And just for the records, you used both https://github.com/mongodb/mongo/commit/107858d4d2ffd9f0690def5108898a8b4be70350 and https://github.com/mongodb/mongo/commit/e78b2bf6eaa0c43bd76dbb841add167b443d2bb0?
