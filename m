From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Wed, 20 Apr 2022 17:27:08 +0000
Message-ID: <167867.rc854384586@nixpkgs.nixlore.dev>
In-Reply-To: <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev> <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#discussion_r854384586
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
>      autoconf-archive
>      pkg-config
>      autoreconfHook
> +  ] ++ lib.optionals enablePython [
> +    python3

If python is used at runtime then it needs to go to buildInputs. If we are executing it at build time we need the entry in both.
