From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Mon, 31 May 2021 15:58:09 +0000
Message-ID: <108055.rc642578643@nixpkgs.nixlore.dev>
In-Reply-To: <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.patch.239c301752b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r642578643
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX" \
> +
> +    substituteInPlace src/version.h.in \
> +      --replace "@GIT_VERSION@" "v${version}" \
> +      --replace "@GIT_DATE@" "1970-01-01" \
> +      --replace "@GIT_BRANCH@" "master" \

I'd also change this to `v${version}`.
