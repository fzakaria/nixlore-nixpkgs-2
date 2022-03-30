From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin-ffmpeg: init at 4.4.1-4, use as default for jellyfin
Date: Wed, 30 Mar 2022 00:14:47 +0000
Message-ID: <151617.rc838006531@nixpkgs.nixlore.dev>
In-Reply-To: <151617.patch.00f5449a7d94@nixpkgs.nixlore.dev>
References: <151617@nixpkgs.nixlore.dev> <151617.patch.00f5449a7d94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151617#discussion_r838006531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3410,7 +3410,13 @@ with pkgs;
> [...]
> -  jellyfin = callPackage ../servers/jellyfin { };
> +  jellyfin = callPackage ../servers/jellyfin {
> +    ffmpeg = jellyfin-ffmpeg;
> +  };
> +
> +  jellyfin-ffmpeg = callPackage ../development/libraries/jellyfin-ffmpeg {
> +    ffmpeg = ffmpeg_4;
> +  };

```suggestion
  jellyfin = callPackage ../servers/jellyfin {
    ffmpeg = jcallPackage ../development/libraries/jellyfin-ffmpeg { };
  };
```
I think we should make this internal to jellyfin. What do you think?
