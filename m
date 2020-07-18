From: "ktor" <ktor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zettlr: init at 1.7.5
Date: Sat, 18 Jul 2020 15:02:51 +0000
Message-ID: <92799.rc456798201@nixpkgs.nixlore.dev>
In-Reply-To: <92799.rc454867808@nixpkgs.nixlore.dev>
References: <92799@nixpkgs.nixlore.dev> <92799.rc454867808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92799#discussion_r456798201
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

oh, I a mistake, I thought it's taking the list of additional dependencies from the appimage app itself :/
