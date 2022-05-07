From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 17:56:01 +0000
Message-ID: <171959.rc867377945@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc867371246@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc867371246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867377945
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -107,15 +117,24 @@ stdenv.mkDerivation rec {
>      ninja
>      autoconf # for vendored jemalloc
>      flatbuffers
> -  ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
> +  ] ++ lib.optional enableCuda [
> +    addOpenGLRunpath

I am also patching the tests, which will run successfully with the right `--option extra-sandbox-paths` argument.
