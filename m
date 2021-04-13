From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: init at 1.3.1
Date: Tue, 13 Apr 2021 11:34:28 +0000
Message-ID: <119293.rc612364358@nixpkgs.nixlore.dev>
In-Reply-To: <119293.rc612362343@nixpkgs.nixlore.dev>
References: <119293@nixpkgs.nixlore.dev> <119293.rc612362343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119293#discussion_r612364358
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  patches = [
> +    # Fix hwdec for wayland (https://github.com/iwalton3/jellyfin-media-player/pull/23)
> +    (fetchpatch {
> +      url = "https://github.com/iwalton3/jellyfin-media-player/commit/6ae471023a30b1f16d2ed54bf48717af1483352e.patch";
> +      sha256 = "sha256-736xpCJ7L1f8oX7HOMYCFzbzC2ZnH6tXUdw1y/fPG4w=";
> +    })
> +  ] ++ lib.optionals stdenv.isDarwin [

Nope, doesn't impact the linux build - removed the conditional.
