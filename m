From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.4.2 -> 4.4.3
Date: Fri, 13 Oct 2023 23:43:31 +0000
Message-ID: <259899.rc1358960339@nixpkgs.nixlore.dev>
In-Reply-To: <259899.patch.f04ac6e5185c@nixpkgs.nixlore.dev>
References: <259899@nixpkgs.nixlore.dev> <259899.patch.f04ac6e5185c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259899#discussion_r1358960339
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
> @@ -13,79 +13,82 @@
> [...]
> +      libPath = lib.makeLibraryPath [
> +        libpulseaudio
> +        pipewire
> +      ];
> +      binPath = lib.makeBinPath [
> +        xdg-utils
> +      ];
> +    in

This can be moved before `buildNpmPackage` to make the diff of `installPhase` much lighter.
