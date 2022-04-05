From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacity: 3.0.2 -> 3.1.3
Date: Tue, 05 Apr 2022 16:24:47 +0000
Message-ID: <152273.rc843014424@nixpkgs.nixlore.dev>
In-Reply-To: <152273.rc842978586@nixpkgs.nixlore.dev>
References: <152273@nixpkgs.nixlore.dev> <152273.rc842978586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152273#discussion_r843014424
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -74,41 +81,31 @@ let
> [...]
> -    ./0001-Use-a-different-approach-to-estimate-the-disk-space-.patch
> +    # Use XDG dirs by default on Linux https://github.com/audacity/audacity/pull/831
> +    # Fails https://github.com/audacity/audacity/pull/831#issuecomment-1001248803
> +    # (fetchpatch {
> +    #   url = "https://github.com/audacity/audacity/commit/7f8135e112a0e1e8e906abab9339680d1e491441.patch";
> +    #   sha256 = "0zp2iydd46analda9cfnbmzdkjphz5m7dynrdj5qdnmq6j3px9fw";
> +    #   name = "audacity_xdg_paths.patch";
> +    # })

Yup, the default patch phase runs `prePatch`, then applies all the `patches`, then `postPatch`
