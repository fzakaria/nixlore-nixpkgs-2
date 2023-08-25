From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar-client: adapt and update to 3.0.7
Date: Fri, 25 Aug 2023 17:22:47 +0000
Message-ID: <243779.rc1305942119@nixpkgs.nixlore.dev>
In-Reply-To: <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
References: <243779@nixpkgs.nixlore.dev> <243779.patch.75ce7214f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243779#discussion_r1305942119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -1,45 +1,37 @@
> [...]
>    src = fetchurl {
>      url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}.AppImage";
> -    name = "lunar-client.AppImage";
> -    hash = "sha256-8F6inLctNLCrTvO/f4IWHclpm/6vqW44NKbct0Epp4s=";
> +    hash = "sha256-ujDiGfs2py/Sanh1sgXGLfP4ergm3O4p90B4M3WgU54=";
>    };
> +
> +  appimageContents = appimageTools.extract { inherit name src; };

```suggestion
  appimageContents = appimageTools.extract { inherit pname version src; };
```
