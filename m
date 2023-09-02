From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dorion: init at 1.0.1
Date: Sat, 02 Sep 2023 19:34:48 +0000
Message-ID: <252627.rc1313963016@nixpkgs.nixlore.dev>
In-Reply-To: <252627.patch.b5088e151c2a@nixpkgs.nixlore.dev>
References: <252627@nixpkgs.nixlore.dev> <252627.patch.b5088e151c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252627#discussion_r1313963016
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dorion/default.nix b/pkgs/applications/networking/instant-messengers/dorion/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  name = "dorion";
> +  version = "1.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/SpikeHD/Dorion/releases/download/v${version}/Dorion_${version}_amd64.deb";
> +    sha256 = "sha256-IYqJ5mz+XGHf4GVSW2Mq/z8xWLs4Y4KRWZ6fAtIg2tk=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
