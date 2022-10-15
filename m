From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] huggle: init at 3.4.10
Date: Sat, 15 Oct 2022 14:17:39 +0000
Message-ID: <194946.rc996312459@nixpkgs.nixlore.dev>
In-Reply-To: <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
References: <194946@nixpkgs.nixlore.dev> <194946.patch.075649e87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194946#discussion_r996312459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/huggle/01-extensions.patch b/pkgs/applications/misc/huggle/01-extensions.patch
> @@ -0,0 +1,112 @@
> [...]
> +--- a/src/extensions/mass-delivery/CMakeLists.txt
> ++++ b/src/extensions/mass-delivery/CMakeLists.txt
> +@@ -75,5 +75,5 @@ INCLUDE_DIRECTORIES(${CMAKE_CURRENT_BINARY_DIR})
> + if (LINUX_SNAP)
> +     INSTALL(TARGETS huggle_md DESTINATION bin/extensions)
> + else()
> +-    INSTALL(TARGETS huggle_md DESTINATION share/huggle/extensions)
> ++    INSTALL(TARGETS huggle_md DESTINATION @out@/extensions)

This path seems reasonable to me and already in $out. Why change it? Maybe we just need to change DESTINATION? We should try to do as little patching as possible.
