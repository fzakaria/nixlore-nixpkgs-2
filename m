From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Mon, 12 Jul 2021 09:27:15 +0000
Message-ID: <121601.rc667771782@nixpkgs.nixlore.dev>
In-Reply-To: <121601.rc665793415@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.rc665793415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r667771782
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  installPhase = ''
> +    # Install all files to JLink first
> +    mkdir -p $out/JLink
> +    cp -r * $out/JLink
> +
> +    # Symlink all binaries into bin
> +    mkdir -p $out/bin
> +    for prog in $out/JLink/J*; do

Yes, indeed it does. There is some requirement to have some of these files relative to the executable. Where would you move them instead? `share/JLink` maybe?
