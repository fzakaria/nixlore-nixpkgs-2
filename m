From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Tue, 10 May 2022 15:17:03 +0000
Message-ID: <163279.rc869367904@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r869367904
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,21 +17,16 @@ stdenv.mkDerivation rec {
> [...]
> +  cmakeDir = "../cmake_unofficial";
>  
> -  # pkgs/build-support/setup-hooks/compress-man-pages.sh hook fails
> -  # to compress symlinked manpages. Avoid compressing manpages until
> -  # it's fixed.
> -  dontGzipMan = true;
> +  cmakeFlags = [
> +    "-DXXHASH_BUILD_XXHSUM=${if buildXXHSum then "ON" else "OFF"}"

Is there a reason not to build this? It could go to `bin` output.
