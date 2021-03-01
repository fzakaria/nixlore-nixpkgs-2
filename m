From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Mon, 01 Mar 2021 21:49:43 +0000
Message-ID: <113932.rc585074365@nixpkgs.nixlore.dev>
In-Reply-To: <113932.rc585023667@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev> <113932.rc585023667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#discussion_r585074365
X-GitHub-Login: veehaitch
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

Thanks! Deleted the patch and added the flag.
