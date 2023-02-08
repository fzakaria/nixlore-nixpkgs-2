From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.25.1 -> 3.25.2
Date: Wed, 08 Feb 2023 19:53:46 +0000
Message-ID: <215366.rc1100609793@nixpkgs.nixlore.dev>
In-Reply-To: <215366@nixpkgs.nixlore.dev>
References: <215366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215366#discussion_r1100609793
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/002-application-services.diff b/pkgs/development/tools/build-managers/cmake/002-application-services.diff
> @@ -5,8 +5,8 @@ index 9a18184fd3..278d146dd1 100644
>  @@ -933,7 +933,6 @@ endif()
>   # On Apple we need CoreFoundation and CoreServices
>   if(APPLE)
> -   target_link_libraries(CMakeLib "-framework CoreFoundation")
> --  target_link_libraries(CMakeLib "-framework CoreServices")
> +   target_link_libraries(CMakeLib PUBLIC "-framework CoreFoundation")
> +-  target_link_libraries(CMakeLib PUBLIC "-framework CoreServices")

The patch needed to be changed because of this commit: https://github.com/Kitware/CMake/commit/9a24c648ebdc50495bf113a34373d0372bda125b

They just updated the usage syntax for target_link_libraries with the specifier.
