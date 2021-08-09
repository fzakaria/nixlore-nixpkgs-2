From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: add desktop item
Date: Mon, 09 Aug 2021 09:24:10 +0000
Message-ID: <111042.rc685039084@nixpkgs.nixlore.dev>
In-Reply-To: <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
References: <111042@nixpkgs.nixlore.dev> <111042.patch.540b8ee6dc64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111042#discussion_r685039084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcv-rack/default.nix b/pkgs/applications/audio/vcv-rack/default.nix
> @@ -40,6 +41,18 @@ with lib; stdenv.mkDerivation rec {
> [...]
> +    desktopName = "VCV Rack";
> +    genericName = "Eurorack simulator";
> +    comment = "Create music by patching together virtual synthesizer modules";
> +    exec = "Rack";
> +    icon = "Rack";
> +    categories = "AudioVideo;AudioVideoEditing;Audio;";
> +    extraEntries = "Keywords=music;";
> +  }) ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      type = "Application";
      name = pname;
      desktopName = "VCV Rack";
      genericName = "Eurorack simulator";
      comment = "Create music by patching together virtual synthesizer modules";
      exec = "Rack";
      icon = "Rack";
      categories = "AudioVideo;AudioVideoEditing;Audio;";
      extraEntries = "Keywords=music;";
    })
  ];
```
