From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 15:29:09 +0000
Message-ID: <108055.rc634497950@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633966100@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633966100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634497950
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/CMakeLists.txt \
> +      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX"
> +
> +    substituteInPlace src/version.h.in \
> +      --replace "@GIT_VERSION@" "v${version}" \
> +      --replace "@GIT_DATE@" "2020-12-26" \

I think the intention with `GIT_DATE` is to be the date the commit was tagged. But setting it to `1970-01-01` does simplify maintenance.
