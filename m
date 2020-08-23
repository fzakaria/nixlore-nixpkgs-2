From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: enable tests
Date: Sun, 23 Aug 2020 15:24:02 +0000
Message-ID: <96089.rc475232069@nixpkgs.nixlore.dev>
In-Reply-To: <96089.patch.d9aed71a3887@nixpkgs.nixlore.dev>
References: <96089@nixpkgs.nixlore.dev> <96089.patch.d9aed71a3887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96089#discussion_r475232069
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/utf8proc/default.nix b/pkgs/development/libraries/utf8proc/default.nix
> @@ -15,8 +15,13 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [
>      "-DBUILD_SHARED_LIBS=ON"
> +    "-DUTF8PROC_ENABLE_TESTING=ON"
>    ];
>  
> +  # make tests find libutf8proc.so.2
> +  preCheck = "export LD_LIBRARY_PATH=./";

Would `-DCMAKE_SKIP_BUILD_RPATH=OFF` in `cmakeFlags` fix this?
