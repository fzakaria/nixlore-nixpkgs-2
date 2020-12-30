From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chiaki: 1.3.0 -> 2.0.1 & touchpad support
Date: Wed, 30 Dec 2020 18:55:24 +0000
Message-ID: <107983.rc550294225@nixpkgs.nixlore.dev>
In-Reply-To: <107983.r560164517@nixpkgs.nixlore.dev>
References: <107983@nixpkgs.nixlore.dev> <107983.r560164517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107983#discussion_r550294225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25609,7 +25609,10 @@ in
>  
>    chessx = libsForQt5.callPackage ../games/chessx { };
>  
> -  chiaki = libsForQt5.callPackage ../games/chiaki { };
> +  chiaki = libsForQt5.callPackage ../games/chiaki {
> +    libevdev = if stdenv.isDarwin then null else libevdev;
> +    udev = if stdenv.isDarwin then null else udev;
> +  };

```suggestion
  chiaki = libsForQt5.callPackage ../games/chiaki { };
```
