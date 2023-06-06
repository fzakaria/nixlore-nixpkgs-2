From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: compile schemas if present
Date: Tue, 06 Jun 2023 02:12:47 +0000
Message-ID: <235948.rc1218784146@nixpkgs.nixlore.dev>
In-Reply-To: <235948.patch.37695f78bb9b@nixpkgs.nixlore.dev>
References: <235948@nixpkgs.nixlore.dev> <235948.patch.37695f78bb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235948#discussion_r1218784146
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
> @@ -36,7 +36,12 @@ let
>          echo "${metadata}" | base64 --decode > $out/metadata.json
>        '';
>      };
> -    dontBuild = true;
> +    nativeBuildInputs = with pkgs; [ glib ];
> +    buildPhase = ''

It would be good to put `runHook preBuild` in the beginning of `buildPhase` and `runHook postBuild` in the end of `buildPhase` for easy overriding.
