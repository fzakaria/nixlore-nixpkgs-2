From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgedb: init at unstable-2022-06-27
Date: Sun, 03 Jul 2022 13:26:44 +0000
Message-ID: <179992.rc912487550@nixpkgs.nixlore.dev>
In-Reply-To: <179992.rc912478696@nixpkgs.nixlore.dev>
References: <179992@nixpkgs.nixlore.dev> <179992.rc912478696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179992#discussion_r912487550
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/edgedb/default.nix b/pkgs/tools/networking/edgedb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  buildInputs = [
> +    curl
> +  ] ++ lib.optionals stdenv.isDarwin [ CoreServices Security libiconv xz ];
> +
> +  checkFeatures = [ ];
> +
> +  patches = lib.optionals stdenv.isLinux [
> +    (runCommand "0001-dynamically-patchelf-binaries.patch" { CC = stdenv.cc; patchelf = patchelf; } ''

This tool is inspired by rustup and downloads the required `edgedb` server version (as specified in your edgedb project) as a static binary. 
The patch I've added will run patchelf over the downloaded binaries, so that they work on Nix.
