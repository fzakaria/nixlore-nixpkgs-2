From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: Fix aarch64-linux build
Date: Fri, 07 May 2021 18:53:20 +0000
Message-ID: <122082.rc628436540@nixpkgs.nixlore.dev>
In-Reply-To: <122082.patch.de7a477e9a82@nixpkgs.nixlore.dev>
References: <122082@nixpkgs.nixlore.dev> <122082.patch.de7a477e9a82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122082#discussion_r628436540
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -100,15 +104,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    cmakeFlags = [
>      "-DBUILD_RECORDER=OFF" # libopenglrecorder is not in nixpkgs
> -    "-DUSE_SYSTEM_ANGELSCRIPT=OFF" # doesn't work with 2.31.2 or 2.32.0
> +    "-DUSE_SYSTEM_ANGELSCRIPT=OFF" # doesn't work with our 2.35.0 on aarch64-linux
>      "-DCHECK_ASSETS=OFF"
>      "-DUSE_SYSTEM_WIIUSE=ON"
> -    "-DUSE_SYSTEM_ANGELSCRIPT=ON"

this is also removing for x86, should we just use a `optionals stdenv.isAarch64` to opt-out of the cmake flags?
