From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Tue, 21 Dec 2021 22:31:54 +0000
Message-ID: <148257.rc773482465@nixpkgs.nixlore.dev>
In-Reply-To: <148257.patch.a7dade7b3113@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.patch.a7dade7b3113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r773482465
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gvfs/default.nix b/pkgs/development/libraries/gvfs/default.nix
> @@ -108,6 +108,8 @@ stdenv.mkDerivation rec {
>      "-Dkeyring=false"
>      "-Dhttp=false"
>      "-Dgoogle=false"
> +  ] ++ lib.optionals (avahi == null) [
> +    "-Ddnssd=false"
>    ] ++ lib.optionals (samba == null) [

I know that this pattern is discouraged, but I don't really want to crawl through all the packages and search where `samba=null` is used and replace both...
