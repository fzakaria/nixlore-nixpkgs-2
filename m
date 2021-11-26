From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 14:47:22 +0000
Message-ID: <147429.rc757558069@nixpkgs.nixlore.dev>
In-Reply-To: <147429.rc757159463@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.rc757159463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757558069
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -50,7 +60,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" "lib" "doc" "man" ];
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isStatic

Fixed.
