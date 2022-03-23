From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiatracker: init at 1.3
Date: Wed, 23 Mar 2022 10:46:03 +0000
Message-ID: <158645.rc833113649@nixpkgs.nixlore.dev>
In-Reply-To: <158645.patch.35c11a3190c6@nixpkgs.nixlore.dev>
References: <158645@nixpkgs.nixlore.dev> <158645.patch.35c11a3190c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158645#discussion_r833113649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tiatracker/default.nix b/pkgs/applications/audio/tiatracker/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    qtbase
> +    SDL2
> +  ];
> +
> +  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [ desktopItem ];

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "TIATracker";
      desktopName = "TIATracker";
      comment = meta.description;
      exec = "TIATracker";
      icon = "tiatracker";
      type = "Application";
      categories = "AudioVideo;AudioVideoEditing;";
      extraEntries = "Keywords=tracker;music;";
    })
  ];
```
