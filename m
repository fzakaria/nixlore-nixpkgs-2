From: "swdunlop" <swdunlop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awless: avoid building on aarch64-linux
Date: Sat, 21 May 2022 02:13:30 +0000
Message-ID: <173792.rc878630012@nixpkgs.nixlore.dev>
In-Reply-To: <173792.rc878538960@nixpkgs.nixlore.dev>
References: <173792@nixpkgs.nixlore.dev> <173792.rc878538960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173792#discussion_r878630012
X-GitHub-Login: swdunlop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
> @@ -16,7 +16,7 @@ buildGoPackage rec {
>    meta = with lib; {
>      homepage = "https://github.com/wallix/awless/";
>      description = "A Mighty CLI for AWS";
> -    platforms = with platforms; linux ++ darwin;
> +    platforms = with platforms; [ "i686-linux" "x86_64-linux" ]++ darwin;

Good point -- this was suggested in the larger #173671 PR which marks various packages as broken.
