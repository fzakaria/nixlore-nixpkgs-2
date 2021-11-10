From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix cross
Date: Wed, 10 Nov 2021 12:32:46 +0000
Message-ID: <145266.rc746542916@nixpkgs.nixlore.dev>
In-Reply-To: <145266.patch.1a43010e4f70@nixpkgs.nixlore.dev>
References: <145266@nixpkgs.nixlore.dev> <145266.patch.1a43010e4f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145266#discussion_r746542916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -1,10 +1,19 @@
> [...]
>  }:
>  
> +let
> +  print-camera-list-prefix = if stdenv.buildPlatform == stdenv.hostPlatform then
> +    "$out"
> +  else
> +    buildPackages.libgphoto2;
> +in

Maybe move the let in to postInstall?
