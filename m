From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Fri, 09 Jul 2021 23:51:32 +0000
Message-ID: <129491.rc667257911@nixpkgs.nixlore.dev>
In-Reply-To: <129491.rc667247260@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.rc667247260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r667257911
X-GitHub-Login: mikepurvis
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

Sure, I had seen packages done both ways, and also indications that `rec` is bad practice.
