From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.4 -> 0.5
Date: Mon, 07 Dec 2020 18:34:44 +0000
Message-ID: <106264.rc537735079@nixpkgs.nixlore.dev>
In-Reply-To: <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
References: <106264@nixpkgs.nixlore.dev> <106264.patch.ec9bdbccb96f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106264#discussion_r537735079
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -17,6 +17,9 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin
>      cp openrgb $out/bin
> +
> +    mkdir -p $out/etc/udev/rules.d
> +    cp 60-openrgb.rules $out/etc/udev/rules.d

we should probably make this into a module, and allow for this to be setup correctly for NixOS

but can be done in a later PR
