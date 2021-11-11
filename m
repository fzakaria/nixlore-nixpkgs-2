From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix cross
Date: Thu, 11 Nov 2021 20:53:36 +0000
Message-ID: <145266.rc747810410@nixpkgs.nixlore.dev>
In-Reply-To: <145266.patch.1a43010e4f70@nixpkgs.nixlore.dev>
References: <145266@nixpkgs.nixlore.dev> <145266.patch.1a43010e4f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145266#discussion_r747810410
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -35,9 +37,16 @@ stdenv.mkDerivation rec {
> [...]
> +    else
> +      buildPackages.libgphoto2;
> +  in ''
>      mkdir -p $out/lib/udev/rules.d
> -    $out/lib/libgphoto2/print-camera-list udev-rules version 175 group camera >$out/lib/udev/rules.d/40-gphoto2.rules
> +    ${executablePrefix}/lib/libgphoto2/print-camera-list \
> +        udev-rules version 175 group camera \
> +        >$out/lib/udev/rules.d/40-gphoto2.rules

Opened https://github.com/NixOS/nixpkgs/issues/145544 about this weirdness.
