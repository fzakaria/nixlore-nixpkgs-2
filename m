From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libaom: Fix static compilation
Date: Fri, 30 Sep 2022 00:24:29 +0000
Message-ID: <179266.rc984114170@nixpkgs.nixlore.dev>
In-Reply-To: <179266.rc966841611@nixpkgs.nixlore.dev>
References: <179266@nixpkgs.nixlore.dev> <179266.rc966841611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179266#discussion_r984114170
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libaom/default.nix b/pkgs/development/libraries/libaom/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
>      # CPU detection isn't supported on Darwin and breaks the aarch64-darwin build:
>      "-DCONFIG_RUNTIME_CPU_DETECT=0"
> -  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform && !stdenv.hostPlatform.isStatic) [

That makes sense, thanks!
