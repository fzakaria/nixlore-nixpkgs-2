From: "neverupdate" <neverupdate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather-wallet: init at 2.1.0
Date: Sun, 14 Aug 2022 23:01:48 +0000
Message-ID: <186382.rc945353809@nixpkgs.nixlore.dev>
In-Reply-To: <186382.rc945279083@nixpkgs.nixlore.dev>
References: <186382@nixpkgs.nixlore.dev> <186382.rc945279083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186382#discussion_r945353809
X-GitHub-Login: neverupdate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/feather-wallet/install_fix.patch b/pkgs/applications/blockchains/feather-wallet/install_fix.patch
> @@ -0,0 +1,11 @@
> [...]
> +--- a/src/CMakeLists.txt
> ++++ b/src/CMakeLists.txt
> +@@ -302,5 +302,5 @@ if(APPLE)
> + endif()
> + 
> + install(TARGETS feather
> +-        DESTINATION ${CMAKE_INSTALL_PREFIX}
> ++        DESTINATION ${CMAKE_INSTALL_PREFIX}/bin

I think the `CMAKE_INSTALL_PREFIX` is fine, the problem is that the executable was being installed at the root, not in the `${CMAKE_INSTALL_PREFIX}/bin` directory. I should probably report this to upstream.
