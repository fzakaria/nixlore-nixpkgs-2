From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emuflight-configurator: init at 0.3.5
Date: Tue, 22 Jun 2021 08:10:24 +0000
Message-ID: <127524.rc655980858@nixpkgs.nixlore.dev>
In-Reply-To: <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
References: <127524@nixpkgs.nixlore.dev> <127524.patch.fac2f63654ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127524#discussion_r655980858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/robotics/emuflight-configurator/default.nix b/pkgs/applications/science/robotics/emuflight-configurator/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/emuflight/EmuConfigurator/releases/download/${version}/emuflight-configurator_${version}_linux64.zip";
> +    sha256 = "d55bdc52cf93d58c728ccb296ef912a5fc0f42c57ed95f3ded5f85d1c10838c4";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook unzip copyDesktopItems];
> +
> +  buildInputs = [ gsettings-desktop-schemas gtk3 ];

```suggestion
  buildInputs = [ gsettings-desktop-schemas gtk3 ];
  
  desktopItems = [
    (makeDesktopItem {
      name = pname;
      exec = pname;
      icon = pname;
      comment = "Emuflight configuration tool";
      desktopName = "Emuflight Configurator";
      genericName = "Flight controller configuration tool";
    })
  ];
```
