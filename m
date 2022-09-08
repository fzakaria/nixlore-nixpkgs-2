From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubico-piv-tool: 2.2.1 -> 2.3.0
Date: Thu, 08 Sep 2022 18:35:06 +0000
Message-ID: <190066.rc966299250@nixpkgs.nixlore.dev>
In-Reply-To: <190066.rc964249242@nixpkgs.nixlore.dev>
References: <190066@nixpkgs.nixlore.dev> <190066.rc964249242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190066#discussion_r966299250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "--with-backend=${if withApplePCSC then "macscard" else "pcsc"}" ];
>  
> +  # Workaround with failing tests compilation because of unitialized variables
> +  CFLAGS = [ "-Wno-error=maybe-uninitialized" ];

thats also an option
