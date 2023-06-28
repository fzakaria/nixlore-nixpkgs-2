From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recyclarr: init at 5.1.0
Date: Wed, 28 Jun 2023 14:45:29 +0000
Message-ID: <240119.rc1245345694@nixpkgs.nixlore.dev>
In-Reply-To: <240119.rc1244372586@nixpkgs.nixlore.dev>
References: <240119@nixpkgs.nixlore.dev> <240119.rc1244372586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240119#discussion_r1245345694
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "recyclarr";
> +  version = "5.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/recyclarr/recyclarr/releases/download/v${version}/recyclarr-${os}-${arch}.tar.xz";
> +    inherit hash;
> +  };

Usually I would say building from source is the prefered way even if it is more compute intense, that's why we have cache.nixos.org and the part with it trying to read stuff from it's git history get's patched in many packages but I'm to deep out of my comfort zone to make a clear cut decision so I would rather have some one else review this again. Hope that's fine with you?
