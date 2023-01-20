From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ffmpeg: merge ffmpeg and ffmpeg-full
Date: Fri, 20 Jan 2023 18:20:49 +0000
Message-ID: <204198.rc1082912051@nixpkgs.nixlore.dev>
In-Reply-To: <204198.rc1081322518@nixpkgs.nixlore.dev>
References: <204198@nixpkgs.nixlore.dev> <204198.rc1081322518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204198#discussion_r1082912051
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
>  
>    checkInputs = [ bison ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

This doesn't actually work, oddly.

The manual on cross recommends what I did.

Changing this in future would be a simple search&replace if you have the motivation.
