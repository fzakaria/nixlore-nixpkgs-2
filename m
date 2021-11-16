From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {id3lib,game-music-emu,mpd,a52dec,yabai,handbrake,cmus}: fix on aarch64-darwin
Date: Tue, 16 Nov 2021 18:00:48 +0000
Message-ID: <137942.rc750531909@nixpkgs.nixlore.dev>
In-Reply-To: <137942.patch.717c5c6c8fcd@nixpkgs.nixlore.dev>
References: <137942@nixpkgs.nixlore.dev> <137942.patch.717c5c6c8fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137942#discussion_r750531909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16326,7 +16326,9 @@ with pkgs;
>  
>    icu = icu69;
>  
> -  id3lib = callPackage ../development/libraries/id3lib { };
> +  id3lib = callPackage ../development/libraries/id3lib {
> +    inherit (darwin) libiconv;
> +  };

```suggestion
  id3lib = callPackage ../development/libraries/id3lib { };
```
libiconv is part of top-level.
