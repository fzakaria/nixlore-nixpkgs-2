From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] badlion-client: init at 3.15.0
Date: Thu, 28 Sep 2023 12:59:03 +0000
Message-ID: <255703.rc1340112225@nixpkgs.nixlore.dev>
In-Reply-To: <255703.patch.778f5353045c@nixpkgs.nixlore.dev>
References: <255703@nixpkgs.nixlore.dev> <255703.patch.778f5353045c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255703#discussion_r1340112225
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/badlion-client/default.nix b/pkgs/games/badlion-client/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      install -Dm444 ${appimageContents}/BadlionClient.desktop $out/share/applications/BadlionClient.desktop
> +      install -Dm444 ${appimageContents}/BadlionClient.png $out/share/pixmaps/BadlionClient.png
> +      substituteInPlace $out/share/applications/BadlionClient.desktop \
> +        --replace 'Exec=AppRun --no-sandbox %U' 'Exec=badlion-client'
> +    '';
> +
> +    meta = with lib; {
> +      description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more.";

We usually require that `description` does not end in a period.
```suggestion
      description = "The Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
```
