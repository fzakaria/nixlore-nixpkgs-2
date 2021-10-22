From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Fri, 22 Oct 2021 18:42:27 +0000
Message-ID: <126411.rc734768867@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734716871@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734716871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r734768867
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -44,6 +44,10 @@ common = rec { # attributes common to both builds
>  
>    prePatch = ''
>      sed -i 's,[^"]*/var/log,/var/log,g' storage/mroonga/vendor/groonga/CMakeLists.txt
> +    sed -i 's,/version\>,/version_full,' storage/mroonga/CMakeLists.txt
> +    mv storage/mroonga/version storage/mroonga/version_full
> +    sed -i 's,/VERSION\>,/VERSION_FULL,' cmake/mysql_version.cmake
> +    mv VERSION VERSION_FULL

Cool, my bad.  Can we have a comment explaining why this is required?
