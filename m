From: "dxops" <dxops@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: 7.34.1 -> 7.36.1
Date: Mon, 14 Mar 2022 21:06:47 +0000
Message-ID: <164166.rc826379361@nixpkgs.nixlore.dev>
In-Reply-To: <164166.patch.ff2461f0b6a7@nixpkgs.nixlore.dev>
References: <164166@nixpkgs.nixlore.dev> <164166.patch.ff2461f0b6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164166#discussion_r826379361
X-GitHub-Login: dxops
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -55,15 +55,7 @@ stdenv.mkDerivation rec {
> [...]
> -        libffmpeg.so \
> -        locales \
> -        resources \
> -        resources.pak \
> -        termius-app \
> -        v8_context_snapshot.bin \
> -        $out/opt/termius
> +    cp -r ./ $out/opt/termius

Multiple files failed in this upgrade - chrome_100_percent.pak, chrome_200_percent.pak, libGLESv2.so so it's better to copy all files to be confident that termius will work on all devices
