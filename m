From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Tue, 03 Oct 2023 12:43:59 +0000
Message-ID: <212930.rc1344039360@nixpkgs.nixlore.dev>
In-Reply-To: <212930.patch.d1b4230d589f@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev> <212930.patch.d1b4230d589f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#discussion_r1344039360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36175,6 +36177,7 @@ with pkgs;
>    };
>    transmission-gtk = transmission.override { enableGTK3 = true; };
>    transmission-qt = transmission.override { enableQt = true; };
> +  transmission-withoutSystemd = transmission.override { enableSystemd = false; };

```suggestion
  transmission_noSystemd = transmission.override { enableSystemd = false; };
```

I think we're meant to use underscores for variants (as opposed to `-` for actual names of packages).
[naming guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming)
