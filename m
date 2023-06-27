From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recyclarr: init at 5.1.0
Date: Tue, 27 Jun 2023 21:18:32 +0000
Message-ID: <240119.rc1244371735@nixpkgs.nixlore.dev>
In-Reply-To: <240119.patch.26f2e8922c52@nixpkgs.nixlore.dev>
References: <240119@nixpkgs.nixlore.dev> <240119.patch.26f2e8922c52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240119#discussion_r1244371735
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/recyclarr/default.nix b/pkgs/tools/video/recyclarr/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
> +  buildInputs = [ icu zlib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp recyclarr $out/bin

does it work if you symlink the binary like for example here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems/btrfs.nix#L70
