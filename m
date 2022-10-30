From: "flxzt" <flxzt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Sun, 30 Oct 2022 17:16:26 +0000
Message-ID: <194232.rc1008897874@nixpkgs.nixlore.dev>
In-Reply-To: <194232.rc1008870787@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.rc1008870787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1008897874
X-GitHub-Login: flxzt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -54,6 +57,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      alsa-lib
> +    cmake

Hey. CMake is needed, one of the dependency crates is using https://crates.io/crates/cmake for building a C++ library. I should have added it as a required program to the meson build script, I forgot to do that
