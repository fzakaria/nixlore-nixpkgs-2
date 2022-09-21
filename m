From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.jebbs.plantuml: init at 2.17.4
Date: Wed, 21 Sep 2022 14:37:41 +0000
Message-ID: <192253.rc976596377@nixpkgs.nixlore.dev>
In-Reply-To: <192253.patch.5ca3d56bc156@nixpkgs.nixlore.dev>
References: <192253@nixpkgs.nixlore.dev> <192253.patch.5ca3d56bc156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192253#discussion_r976596377
X-GitHub-Login: superherointj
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

```suggestion
          description = "A Visual Studio Code extension for supporting Rich PlantUML";
```
* Feel free to correct my sentence. Goal was to say it is a VSCode extension.
