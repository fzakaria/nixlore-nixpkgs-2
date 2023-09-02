From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcaselector: init at 2.2.2
Date: Sat, 02 Sep 2023 19:46:58 +0000
Message-ID: <251925.rc1313966613@nixpkgs.nixlore.dev>
In-Reply-To: <251925.patch.8c2717b70182@nixpkgs.nixlore.dev>
References: <251925@nixpkgs.nixlore.dev> <251925.patch.8c2717b70182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251925#discussion_r1313966613
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/mcaselector/default.nix b/pkgs/tools/games/minecraft/mcaselector/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mcaselector";
> +  version = "2.2.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Querz/mcaselector/releases/download/${finalAttrs.version}/mcaselector-${finalAttrs.version}.jar";
> +    sha256 = "sha256-tOSdzLFxvEJ9LXliwfosMkgcrQLsrW7qDS8vrgPzQoI=";

Prefer `hash = ...` to `sha256 = ...` Both currently work, but the former will make it easier if the algorithm ever needs to change.

Since there could be different hashing algorithms in use, this make sense.
