From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxHash: Build with cmake and allow all platforms
Date: Sat, 04 Jun 2022 13:27:49 +0000
Message-ID: <163279.rc889533126@nixpkgs.nixlore.dev>
In-Reply-To: <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
References: <163279@nixpkgs.nixlore.dev> <163279.patch.1cd975de311d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163279#discussion_r889533126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xxHash/default.nix b/pkgs/development/libraries/xxHash/default.nix
> @@ -11,21 +17,26 @@ stdenv.mkDerivation rec {
> [...]
> +    hash = "sha256-fj+5V5mDhFgWGvrG1E4fEekL4eh7as0ouVvY4wnIHjs=";
> +  })];
>  
> -  outputs = [ "out" "dev" ];
>  
> -  makeFlags = [ "PREFIX=$(dev)" "EXEC_PREFIX=$(out)" ];
> +  nativeBuildInputs = [
> +    # Using unofficial CMake build script to install CMake module files.

I would move the comment to cmakeDir
