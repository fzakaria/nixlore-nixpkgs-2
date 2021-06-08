From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: use nss without p11-kit
Date: Tue, 08 Jun 2021 21:57:27 +0000
Message-ID: <126271.rc647821782@nixpkgs.nixlore.dev>
In-Reply-To: <126271.patch.42e25d855fa9@nixpkgs.nixlore.dev>
References: <126271@nixpkgs.nixlore.dev> <126271.patch.42e25d855fa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126271#discussion_r647821782
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -116,7 +116,7 @@ let
>                  then overrideCC stdenv llvmPackages.clangUseLLVM
>                  else stdenv;
>  
> -  nss_pkg = if lib.versionOlder ffversion "83" then nss_3_53 else nss;
> +  nss_pkg = if lib.versionOlder ffversion "83" then nss_3_53 else nss.override { useP11kit = false; };

do you mind adding a comment, for future contributors as well as seems unusual
