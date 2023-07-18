From: "gngram" <gngram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfred,batctl: fix cross compilation
Date: Tue, 18 Jul 2023 05:27:00 +0000
Message-ID: <244065.rc1266239805@nixpkgs.nixlore.dev>
In-Reply-To: <244065.rc1266083695@nixpkgs.nixlore.dev>
References: <244065@nixpkgs.nixlore.dev> <244065.rc1266083695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244065#discussion_r1266239805
X-GitHub-Login: gngram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/batman-adv/alfred.nix b/pkgs/os-specific/linux/batman-adv/alfred.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>    buildInputs = [ gpsd libcap libnl ];
>  
>    preBuild = ''
> -    makeFlags="PREFIX=$out PKG_CONFIG=${pkg-config}/bin/${pkg-config.targetPrefix}pkg-config"
> +    makeFlags="PREFIX=$out"
>    '';

makeFlags is string not a list. I am not sure about why editorconfig-checker is failing.
