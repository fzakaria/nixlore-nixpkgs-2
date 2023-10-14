From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check: fix compilation on cross-compiled musl
Date: Sat, 14 Oct 2023 14:36:20 +0000
Message-ID: <260675.rc1359428602@nixpkgs.nixlore.dev>
In-Reply-To: <260675.patch.79cca073ceb1@nixpkgs.nixlore.dev>
References: <260675@nixpkgs.nixlore.dev> <260675.patch.79cca073ceb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260675#discussion_r1359428602
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/check/default.nix b/pkgs/development/libraries/check/default.nix
> @@ -11,11 +15,16 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  # Test can randomly fail: https://hydra.nixos.org/build/7243912
> -  doCheck = false;
> +  # fortify breaks the libcompat vsnprintf implementation
> +  hardeningDisable = lib.optionals (stdenv.hostPlatform.isMusl && (stdenv.hostPlatform != stdenv.buildPlatform)) [ "fortify" ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];

why the autoreconfHook? pkgsStatic.check also builds without it
