From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: fix build for ffmpeg>=4.3
Date: Sun, 23 May 2021 16:54:36 +0000
Message-ID: <124162.rc637573732@nixpkgs.nixlore.dev>
In-Reply-To: <124162.rc637560651@nixpkgs.nixlore.dev>
References: <124162@nixpkgs.nixlore.dev> <124162.rc637560651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124162#discussion_r637573732
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -26,6 +27,14 @@ mkDerivation rec {
>      sha256 = "sha256-vfp/vacIItlPP5dR7jzDT7oOUNFnjvvdR46yi79EJKU=";
>    };
>  
> +  patches = [
> +    # adds ffmpeg 4.3 compatibility, remove for ppsspp 1.12
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/hrydgard/ppsspp/pull/14176.patch";

Thanks, tested & updated it!
