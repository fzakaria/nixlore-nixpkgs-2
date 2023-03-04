From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: enable strictDeps
Date: Sat, 04 Mar 2023 12:01:37 +0000
Message-ID: <219418.rc1125453105@nixpkgs.nixlore.dev>
In-Reply-To: <219418.rc1125433292@nixpkgs.nixlore.dev>
References: <219418@nixpkgs.nixlore.dev> <219418.rc1125433292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219418#discussion_r1125453105
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -46,7 +46,9 @@ stdenv.mkDerivation rec {
>      pkg-config
>    ];
>  
> +  strictDeps = true;
>    nativeBuildInputs = [
> +    dbus

Done! It turned out that I missed the fact that the error happens during the check phase, so I moved `dbus` to `nativeCheckInputs` which seems to make more sense.
