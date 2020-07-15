From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zettlr: init at 1.7.5
Date: Wed, 15 Jul 2020 08:05:06 +0000
Message-ID: <92799.rc454867808@nixpkgs.nixlore.dev>
In-Reply-To: <92799.patch.f6e84d891b5d@nixpkgs.nixlore.dev>
References: <92799@nixpkgs.nixlore.dev> <92799.patch.f6e84d891b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92799#discussion_r454867808
X-GitHub-Login: ktor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zettlr/default.nix b/pkgs/applications/misc/zettlr/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  inherit name src;
> +
> +  profile = ''
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS
> +  '';
> +
> +  multiPkgs = null; # no 32bit needed
> +  extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;

nice!
