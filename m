From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 01 Mar 2021 20:22:52 +0000
Message-ID: <113932.rc585023667@nixpkgs.nixlore.dev>
In-Reply-To: <113932.patch.d9b81a8cab91@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.patch.d9b81a8cab91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r585023667
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/dont-codesign-on-mac.diff b/pkgs/shells/fish/dont-codesign-on-mac.diff
> @@ -4,9 +4,9 @@ index 7d220a032..786b60e6e 100644
>  +++ b/CMakeLists.txt
>  @@ -183,7 +183,6 @@ ENDFUNCTION(CODESIGN_ON_MAC target)
>   # Define a function to link dependencies.
> - FUNCTION(FISH_LINK_DEPS_AND_SIGN target)
> -   TARGET_LINK_LIBRARIES(${target} fishlib)
> --  CODESIGN_ON_MAC(${target})
> - ENDFUNCTION(FISH_LINK_DEPS_AND_SIGN)
> + function(FISH_LINK_DEPS_AND_SIGN target)

This patch can be dropped and replaced by adding `-DMAC_CODESIGN_ID=OFF` to the `cmakeFlags` (see: https://github.com/fish-shell/fish-shell/issues/6952#issuecomment-620751620).
