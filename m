From: "baldo" <baldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: Fix startup issues and unbreak the derivation.
Date: Sat, 05 Dec 2020 18:44:27 +0000
Message-ID: <105793.rc536854928@nixpkgs.nixlore.dev>
In-Reply-To: <105793.rc536831031@nixpkgs.nixlore.dev>
References: <105793@nixpkgs.nixlore.dev> <105793.rc536831031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105793#discussion_r536854928
X-GitHub-Login: baldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mapmap/default.nix b/pkgs/applications/video/mapmap/default.nix
> @@ -37,6 +40,14 @@ mkDerivation rec {
>      gst_all_1.gst-vaapi
>    ];
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "message-handler-segfault.patch";
> +      url = "https://github.com/mapmapteam/mapmap/pull/519.patch";

Good catch. Done.
