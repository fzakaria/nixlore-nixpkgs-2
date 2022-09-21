From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.jebbs.plantuml: init at 2.17.4
Date: Wed, 21 Sep 2022 15:22:28 +0000
Message-ID: <192253.rc976651918@nixpkgs.nixlore.dev>
In-Reply-To: <192253.rc976596377@nixpkgs.nixlore.dev>
References: <192253@nixpkgs.nixlore.dev> <192253.rc976596377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192253#discussion_r976651918
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1433,6 +1434,29 @@ let
> [...]
> +        nativeBuildInputs = [ jq moreutils ];
> +        postInstall = ''
> +          cd "$out/$installPrefix"
> +          jq '.contributes.configuration.properties."plantuml.java".default = "${plantuml}/bin/plantuml"' package.json | sponge package.json
> +        '';
> +
> +        meta = with lib; {
> +          description = "Rich PlantUML support for Visual Studio Code";

In my opinion, keeping the developer's description is better. 
But, as I'm still inexperienced, I can change if you want to !
