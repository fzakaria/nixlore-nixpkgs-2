From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Thu, 24 Aug 2023 17:16:41 +0000
Message-ID: <250753.rc1304640626@nixpkgs.nixlore.dev>
In-Reply-To: <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev> <250753.patch.12eb3a5731af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#discussion_r1304640626
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/forge/default.nix b/pkgs/development/libraries/forge/default.nix
> @@ -1,38 +1,72 @@
> [...]
> +      --replace 'set(BUILD_OFFLINE OFF)' 'set(BUILD_OFFLINE ON)'
> +  '';
> +
> +  cmakeFlags = [ "-DFETCHCONTENT_FULLY_DISCONNECTED=ON" ];
>  
>    nativeBuildInputs = [
>      cmake
> +    git

It would be nice to have a brief comment explaining why the build wants access to git
