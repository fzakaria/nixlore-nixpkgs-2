From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedora-backgrounds.f34: init at 34.0.1
Date: Thu, 06 May 2021 21:19:40 +0000
Message-ID: <121938.rc627771556@nixpkgs.nixlore.dev>
In-Reply-To: <121938.patch.c234c5b16dc9@nixpkgs.nixlore.dev>
References: <121938@nixpkgs.nixlore.dev> <121938.patch.c234c5b16dc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121938#discussion_r627771556
X-GitHub-Login: SuperSandro2000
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

Why is a patch for this used? We can replace that easily with substituteInPlace.
