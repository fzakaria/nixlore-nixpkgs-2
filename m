From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 16 Mar 2021 14:41:55 +0000
Message-ID: <116501.rc595235216@nixpkgs.nixlore.dev>
In-Reply-To: <116501.rc594968932@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev> <116501.rc594968932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501#discussion_r595235216
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimagekit/default.nix b/pkgs/tools/package-management/appimagekit/default.nix
> @@ -11,29 +11,30 @@ let
>    appimagekit_src = fetchFromGitHub {
>      owner = "AppImage";
>      repo = "AppImageKit";
> -    rev = "b0859501df61cde198b54a317c03b41dbafc98b1";
> -    sha256 = "0qqg79jw9w9rs8c2w3lla4kz62ihafrf7jm370pp1dl8y2i81jzg";
> +    rev = "8bbf694455d00f48d835f56afaa1dabcd9178ba6";
> +    sha256 = "sha256-pqg+joomC5CI9WdKP/h/XKPsruMgZEaIOjPLOqnNPZw=";
> +    fetchSubmodules = true;

If you mean the submodules, then no. There's a submodule `libappimage` which is not in nixpkgs. It's also fairly tightly integrated into AppImageKit (which references files in libappimage, not just the compiled result).

libappimage does have `gtest` as a dependency, which is in nixpkgs. Is there a way to only fetch the one submodule and not the other?
