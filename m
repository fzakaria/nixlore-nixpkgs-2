From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: add branch 6.2
Date: Sat, 07 Nov 2020 12:25:32 +0000
Message-ID: <97683.rc519172461@nixpkgs.nixlore.dev>
In-Reply-To: <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev> <97683.patch.afd80b43f66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683#discussion_r519172461
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/patches/cmakelists-errors-6.2.patch b/pkgs/servers/foundationdb/patches/cmakelists-errors-6.2.patch
> @@ -0,0 +1,19 @@
> [...]
> +@@ -77,11 +77,12 @@ message(STATUS "Current git version ${CURRENT_GIT_VERSION}")
> +
> + if(NOT WIN32)
> +   add_custom_target(version_file ALL DEPENDS ${CMAKE_CURRENT_SOURCE_DIR}/versions.target)
> ++# dirty hack for nixos to stop cmake complaining about version mismatch
> +   execute_process(
> +-    COMMAND ${CMAKE_CURRENT_SOURCE_DIR}/build/get_version.sh ${CMAKE_CURRENT_SOURCE_DIR}/versions.target
> ++    COMMAND bash "-c" "cat ${CMAKE_CURRENT_SOURCE_DIR}/versions.target| grep '<Version>' | sed -e 's,^[^>]*>,,' -e 's,<.*,,'"

It looks to me like you are inlining the scripts to avoid broken shebangs. It looks like vsmake was using `patchShebangs` so I'm not sure if this was broken in 6.1, but only fatal now?

I think patchShebangs should be used if possible or a comment as to this is what it is doing would help for people integrating future versions.
