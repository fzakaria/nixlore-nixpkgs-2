From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: provide both native and cross forms of gcc.libs libraries
Date: Thu, 09 Feb 2023 10:38:31 +0000
Message-ID: <209153.rc1101269198@nixpkgs.nixlore.dev>
In-Reply-To: <209153.patch.2c931bd5f404@nixpkgs.nixlore.dev>
References: <209153@nixpkgs.nixlore.dev> <209153.patch.2c931bd5f404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209153#discussion_r1101269198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
> @@ -203,6 +203,17 @@ preInstall() {
>          ln -s lib "$out/${targetConfig}/lib32"
>          ln -s lib "${!outputLib}/${targetConfig}/lib32"
>      fi
> +

We should migrate this eventually to the normal nix phases and share those between all gcc.

There seems to be also a good chunk of other copy pasted code. Not sure how easily we could group that into a shared file and if it would just reduce readability a lot. Maybe we could also use version ranges when something is not supposed to be done for every gcc version.
