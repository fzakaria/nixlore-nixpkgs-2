From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Wed, 05 May 2021 21:01:14 +0000
Message-ID: <121601.rc626894353@nixpkgs.nixlore.dev>
In-Reply-To: <121601.rc626802868@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.rc626802868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r626894353
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +  buildInputs = [ qt4 libudev ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    # Install all files to JLink first
> +    mkdir -p $out/JLink

I would like to keep each block easily relocatable, as there is not guarantee to how the structure of the download will develop in the future. I am sure I could have combined various calls in this way, also by using `install` instead, but my main focus was really on keeping the install script easily readable.
