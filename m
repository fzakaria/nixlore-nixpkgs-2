From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Tue, 28 Jun 2022 05:46:07 +0000
Message-ID: <172009.rc908056228@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc906890805@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc906890805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r908056228
X-GitHub-Login: Et7f3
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

I added in flag "install-mongod" so it fully built only mongod and mongos. I might be mistaken but test where built but not executed. And I focused on 5.0 (I don't need to do migration) and only second patch was needed.


The first commit (the one that add flag is the one that break) and is fixed by the second commit.

The first commit that fix 4.x is mongodb/mongo@ef08d0d
