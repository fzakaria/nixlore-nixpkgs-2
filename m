From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcftools: patch CVE-2019-5086 and CVE-2019-5087
Date: Sun, 03 Jul 2022 01:50:09 +0000
Message-ID: <179192.rc912418708@nixpkgs.nixlore.dev>
In-Reply-To: <179192.rc911972485@nixpkgs.nixlore.dev>
References: <179192@nixpkgs.nixlore.dev> <179192.rc911972485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179192#discussion_r912418708
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcftools/default.nix b/pkgs/tools/graphics/xcftools/default.nix
> @@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libpng perl gettext ];
>  
> -  patchPhase = ''
> +  patches = [
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/j-jorge/xcftools/pull/15.patch";

done, also changed the repo owner (`j-jorge`-> `gladk`), so that you can see in a web browser which pr it's from by removing the `.patch`
