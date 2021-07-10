From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Sat, 10 Jul 2021 00:47:00 +0000
Message-ID: <129491.rc667266188@nixpkgs.nixlore.dev>
In-Reply-To: <129491.rc667247260@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.rc667247260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r667266188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
> @@ -1,24 +1,68 @@
> [...]
> -stdenv.mkDerivation {
> -  name = "flann-1.9.1";
> +let
> +  pname = "flann";
> +  version = "1.9.1";
> +
> +in stdenv.mkDerivation {
> +  inherit pname version;

rec is only bad practice when used in lib-like scenarios. It is fine to use it like this in nixpkgs.
