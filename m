From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.2.2
Date: Wed, 01 Mar 2023 08:50:12 +0000
Message-ID: <218846.rc1121361180@nixpkgs.nixlore.dev>
In-Reply-To: <218846.rc1121077900@nixpkgs.nixlore.dev>
References: <218846@nixpkgs.nixlore.dev> <218846.rc1121077900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218846#discussion_r1121361180
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  };
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=OFF"
> +    "-DUSE_SYSTEM_CMARK=ON"
> +    "-DUSE_SYSTEM_GIT=ON"
> +    "-DUSE_SYSTEM_HUNSPELL=ON"
> +    # "-DUSE_SYSTEM_LIBGIT2=ON" # upstream uses its own fork of libgit2

The idea of leaving this flag commented is because maybe someday in the future it will make sense to use it (upstream is in the process of updating their fork of `libgit2`). But not the case right now.

Setting it to `OFF` without the comment doesn't make sense for the same reason.
