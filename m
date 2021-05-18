From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 15:32:42 +0000
Message-ID: <108055.rc634501026@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633966100@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633966100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634501026
X-GitHub-Login: cole-h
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

Sounds about right. But I'd rather not have to change it every time it gets updated. Could also just leave it un-substituted. If the release already had this substituted, that would have been cool, but oh well.
