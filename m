From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geopard: init at 1.2.0
Date: Sun, 03 Sep 2023 19:23:00 +0000
Message-ID: <179881.rc1314305407@nixpkgs.nixlore.dev>
In-Reply-To: <179881.patch.9f63a184fead@nixpkgs.nixlore.dev>
References: <179881@nixpkgs.nixlore.dev> <179881.patch.9f63a184fead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179881#discussion_r1314305407
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/geopard/default.nix b/pkgs/applications/networking/browsers/geopard/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "geopard";
> +  version = "1.2.0";
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/Cargo.lock";

I don't think this is allowed. the cargo.lock file needs to be placed next to the default.nix file.
