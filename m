From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: fix wayland build
Date: Sat, 22 Oct 2022 05:28:50 +0000
Message-ID: <196897.rc1002356301@nixpkgs.nixlore.dev>
In-Reply-To: <196897.rc1002326308@nixpkgs.nixlore.dev>
References: <196897@nixpkgs.nixlore.dev> <196897.rc1002326308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196897#discussion_r1002356301
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -26,21 +26,21 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ git ];
>  
> -  buildInputs =  [
> +  buildInputs =  if !waylandSupport then [

I hesitated to do it that way. Will do.
