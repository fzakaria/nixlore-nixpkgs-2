From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Tue, 11 May 2021 02:26:37 +0000
Message-ID: <122140.rc629803307@nixpkgs.nixlore.dev>
In-Reply-To: <122140.rc629731243@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev> <122140.rc629731243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#discussion_r629803307
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
> @@ -32,23 +35,27 @@ mkDerivation {
>    cmakeFlags = [
>      "-DUSE_SYSTEM_LIBPNG=ON"
>      "-DUSE_SYSTEM_FFMPEG=ON"
> +    "-DUSE_SYSTEM_CURL=ON"
> +    # NB: Can't use this yet, our CMake doesn't include FindWolfSSL.cmake
> +    #"-DUSE_SYSTEM_WOLFSSL=ON"

wolfssl is already the latest, it's CMake that's the problem. It doesn't include a way to find wolfssl.
