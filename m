From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedora-backgrounds.f34: init at 34.0.1
Date: Fri, 07 May 2021 05:37:06 +0000
Message-ID: <121938.rc627937270@nixpkgs.nixlore.dev>
In-Reply-To: <121938.rc627771556@nixpkgs.nixlore.dev>
References: <121938@nixpkgs.nixlore.dev> <121938.rc627771556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121938#discussion_r627937270
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/fedora-backgrounds/default.nix b/pkgs/data/misc/fedora-backgrounds/default.nix
> @@ -20,4 +20,15 @@ in {
> [...]
> +  f34 = fedoraBackground rec {
> +    version = "34.0.1";
> +    src = fetchurl {
> +      url = "https://github.com/fedoradesign/backgrounds/releases/download/v${version}/f${lib.versions.major version}-backgrounds-${version}.tar.xz";
> +      hash = "sha256-0gotgQ4N0yE8WZbsu7B3jmUIZrycbqjEMxZl01JcJj4=";
> +    };
> +    # Fix broken symlinks in the Xfce background directory.
> +    patches = [ ./f34-fix-xfce-path.patch ];

To make future breakage a hard error.
