From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 13 Jul 2021 15:54:31 +0000
Message-ID: <130105.rc668898609@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r668898609
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    libxcb
> +    libxshmfence
> +    mesa
> +    nss
> +    wrapGAppsHook
> +  ];
> +
> +  libPath = lib.makeLibraryPath [

The way you're using it, a local let binding would suffice. You shouldn't give it to `mkDerivation` if you don't use the `$libPath` _environment variable_ anywhere. (`${libPath}` inserts the libPath verbatim into the script without creating a variable.)
