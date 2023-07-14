From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: add darwin support
Date: Fri, 14 Jul 2023 21:59:30 +0000
Message-ID: <243510.rc1264205105@nixpkgs.nixlore.dev>
In-Reply-To: <243510.patch.d762c946cb62@nixpkgs.nixlore.dev>
References: <243510@nixpkgs.nixlore.dev> <243510.patch.d762c946cb62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243510#discussion_r1264205105
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
>      description = "Simple, configuration-driven backup software for servers and workstations";
>      homepage = "https://torsion.org/borgmatic/";
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

Perhaps we can try `platforms.all` unless there is something obvious that limits its function on a platform.
