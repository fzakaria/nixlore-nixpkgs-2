From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Sat, 19 Aug 2023 07:29:38 +0000
Message-ID: <249268.rc1299146779@nixpkgs.nixlore.dev>
In-Reply-To: <249268.rc1299096715@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.rc1299096715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1299146779
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -23,7 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-oEgpav4oQ9Sld9PY4TsutS5xEnhQgOHnpQhDesRFTeQ=";
>    };
>  
> -  nativeBuildInputs = [ cmake ninja pkg-config wrapGAppsHook ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://gitlab.com/Remmina/Remmina/-/merge_requests/2525.patch";

Updated :+1:
