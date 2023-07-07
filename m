From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logesq: pass a function to mkDerivation for easier overrides
Date: Fri, 07 Jul 2023 08:46:07 +0000
Message-ID: <242018.rc1255481011@nixpkgs.nixlore.dev>
In-Reply-To: <242018.rc1255414919@nixpkgs.nixlore.dev>
References: <242018@nixpkgs.nixlore.dev> <242018.rc1255414919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242018#discussion_r1255481011
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -8,7 +8,10 @@
>  , nix-update-script
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: let
> +  inherit (finalAttrs) pname version src appimageContents;

> there are indeed many occurrences of these variables.

Ah, indeed.
