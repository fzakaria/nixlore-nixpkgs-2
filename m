From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosfstools: fix build failure in darwin
Date: Mon, 09 May 2022 16:00:15 +0000
Message-ID: <172212.rc868174583@nixpkgs.nixlore.dev>
In-Reply-To: <172212.patch.827200182031@nixpkgs.nixlore.dev>
References: <172212@nixpkgs.nixlore.dev> <172212.patch.827200182031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172212#discussion_r868174583
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dosfstools/default.nix b/pkgs/tools/filesystems/dosfstools/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-2gxB0lQixiHOHw8uTetHekaM57fvUd9zOzSxWnvUz/c=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/dosfstools/dosfstools/commit/77ffb87e8272760b3bb2dec8f722103b0effb801.patch";

Can you add a comment explaining where you got this patch (from a PR, from `master`, etc)?
