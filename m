From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.2.7 -> 4.2.11
Date: Mon, 21 Feb 2022 22:54:10 +0000
Message-ID: <161240.rc811466873@nixpkgs.nixlore.dev>
In-Reply-To: <161240.patch.00725d5dd622@nixpkgs.nixlore.dev>
References: <161240@nixpkgs.nixlore.dev> <161240.patch.00725d5dd622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161240#discussion_r811466873
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/irods/common.nix b/pkgs/tools/filesystems/irods/common.nix
> @@ -28,6 +32,7 @@
>      substituteInPlace CMakeLists.txt --replace "DESTINATION usr/bin" "DESTINATION bin"
>      substituteInPlace CMakeLists.txt --replace "INCLUDE_DIRS usr/include/" "INCLUDE_DIRS include/"
>      substituteInPlace CMakeLists.txt --replace "DESTINATION usr/lib/" "DESTINATION lib/"
> +    substituteInPlace CMakeLists.txt --replace "{IRODS_EXTERNALS_FULLPATH_JSON}/include" "{IRODS_EXTERNALS_FULLPATH_JSON}/include/nlohmann"

```suggestion
    substituteInPlace CMakeLists.txt \
      --replace "DESTINATION usr/bin" "DESTINATION bin" \
      --replace "INCLUDE_DIRS usr/include/" "INCLUDE_DIRS include/" \
      --replace "DESTINATION usr/lib/" "DESTINATION lib/" \
      --replace "{IRODS_EXTERNALS_FULLPATH_JSON}/include" "{IRODS_EXTERNALS_FULLPATH_JSON}/include/nlohmann"
```
